#!/bin/bash
# Pre-push validation for AI Home Building site
# Run before every push to catch missing images, meta tags, broken links, etc.

set -euo pipefail
cd "$(dirname "$0")/.."

ERRORS=0
WARNINGS=0

echo "🔍 Validating AI Home Building site..."
echo ""

# 1. Every article must have a hero <img> tag
echo "=== Hero Images in Articles ==="
for f in articles/*.html; do
    name=$(basename "$f")
    if ! grep -q '<img' "$f"; then
        echo "  ❌ MISSING hero image: $name"
        ERRORS=$((ERRORS + 1))
    fi
done
echo ""

# 2. Every article must have og:image meta tag
echo "=== og:image Meta Tags ==="
for f in articles/*.html; do
    name=$(basename "$f")
    if ! grep -q 'og:image' "$f"; then
        echo "  ❌ MISSING og:image: $name"
        ERRORS=$((ERRORS + 1))
    fi
done
echo ""

# 3. Every article must have twitter:card meta tag
echo "=== twitter:card Meta Tags ==="
for f in articles/*.html; do
    name=$(basename "$f")
    if ! grep -q 'twitter:card' "$f"; then
        echo "  ❌ MISSING twitter:card: $name"
        ERRORS=$((ERRORS + 1))
    fi
done
echo ""

# 4. Index cards must not have gradient placeholders
echo "=== Index Card Placeholders ==="
GRADIENTS=$(grep -c 'background:linear-gradient' index.html 2>/dev/null || true)
# Subtract known UI gradients (calculator, non-card elements)
CARD_GRADIENTS=$(python3 -c "
import re
with open('index.html') as f:
    content = f.read()
cards = re.findall(r'<article class=\"article-card\".*?</article>', content, re.DOTALL)
count = sum(1 for c in cards if 'background:linear-gradient' in c)
print(count)
" 2>/dev/null || echo "0")
if [ "$CARD_GRADIENTS" -gt 0 ]; then
    echo "  ❌ $CARD_GRADIENTS index cards still using gradient placeholders"
    ERRORS=$((ERRORS + CARD_GRADIENTS))
else
    echo "  ✅ All index cards have real images"
fi
echo ""

# 5. Every image referenced in index.html must exist on disk
echo "=== Image File References ==="
ERR_FILE=$(mktemp)
trap 'rm -f "$ERR_FILE"' EXIT
grep -oP 'src="images/[^"]+' index.html | sed 's/src="//' | sed 's/?.*//' | sort -u | while read -r img; do
    if [ ! -f "$img" ]; then
        echo "  ❌ MISSING file: $img"
        # Can't increment ERRORS in subshell, use temp file
        echo "1" >> "$ERR_FILE"
    fi
done
count=$(wc -l < "$ERR_FILE")
if [ "$count" -gt 0 ]; then
    ERRORS=$((ERRORS + count))
fi
: > "$ERR_FILE"

# Also check article image references
for f in articles/*.html; do
    (grep -oP 'src="[^"]*images/[^"]+' "$f" 2>/dev/null || true) | sed 's/src="//' | sed 's|^\.\./||' | sed 's/?.*//' | while read -r img; do
        if [ ! -f "$img" ]; then
            echo "  ❌ MISSING file in $(basename "$f"): $img"
            echo "1" >> "$ERR_FILE"
        fi
    done
done
count=$(wc -l < "$ERR_FILE")
if [ "$count" -gt 0 ]; then
    ERRORS=$((ERRORS + count))
else
    echo "  ✅ All referenced images exist"
fi
echo ""

# 6. Article count consistency
# NOTE (2026-11-30): the old check compared articles/*.html only against total
# index cards. Since the Muse refocus, cards span articles/ (legacy
# homebuilding) AND stories/ (Muse + legacy), and the archive intentionally
# does not card every legacy file, so file count != card count is expected.
# Enforce the invariants that actually matter instead:
#   - no duplicate card hrefs
#   - every card href resolves to a file on disk
#   - every Muse story (stories/muse-*.html) is carded
#   - every sitemap article URL resolves to a file on disk
#     (directory-style .../index.html URLs count as resolving)
echo "=== Article Count ==="
python3 - <<'PYEOF' > /tmp/validate_count.txt 2>&1
import os, re
from collections import Counter
from urllib.parse import urlparse

def top_html(d):
    return {d + '/' + f for f in os.listdir(d) if f.endswith('.html')} if os.path.isdir(d) else set()

art_files = top_html('articles')
sto_files = top_html('stories')
files = art_files | sto_files
# directory-style article dirs (e.g. articles/<slug>/index.html) resolve too
for d in ('articles', 'stories'):
    if os.path.isdir(d):
        for name in os.listdir(d):
            p = os.path.join(d, name, 'index.html')
            if os.path.isfile(p):
                files.add(p)

content = open('index.html').read()
cards = re.findall(r'<article class="article-card".*?</article>', content, re.S)
hrefs = [re.search(r'href="([^"]+)"', c).group(1).split('?')[0].split('#')[0]
         for c in cards if re.search(r'href="([^"]+)"', c)]
dups = [h for h, n in Counter(hrefs).items() if n > 1]
missing = sorted({h for h in hrefs if not h.startswith('http') and h not in files})
muse_files = {f for f in sto_files if f.startswith('stories/muse-')}
uncarded_muse = sorted(muse_files - set(hrefs))

sm = open('sitemap.xml').read() if os.path.exists('sitemap.xml') else ''
sm_paths = []
for u in re.findall(r'<loc>([^<]+)</loc>', sm):
    p = urlparse(u).path.replace('/aihomebuilding/', '', 1).lstrip('/')
    if p.endswith('.html') and ('stories/' in p or 'articles/' in p):
        sm_paths.append(p)
sm_missing = sorted({p for p in sm_paths if p not in files})

print(f"FILES articles={len(art_files)} stories={len(sto_files)} total={len(files)}")
print(f"CARDS total={len(cards)} unique_hrefs={len(set(hrefs))}")
print(f"MUSE_STORIES files={len(muse_files)} carded={len(muse_files - set(uncarded_muse))}")
print(f"SITEMAP article_urls={len(sm_paths)} unique={len(set(sm_paths))}")
print(f"DUPS {' '.join(dups) if dups else 'none'}")
print(f"MISSING_HREFS {' '.join(missing) if missing else 'none'}")
print(f"UNCARDED_MUSE {' '.join(uncarded_muse) if uncarded_muse else 'none'}")
print(f"SITEMAP_MISSING {' '.join(sm_missing) if sm_missing else 'none'}")
print(f"INFO uncarded_legacy_files={len(files - set(hrefs)) - len(uncarded_muse)} (archive does not card every legacy file)")
PYEOF
cat /tmp/validate_count.txt
DUP_LINE=$(grep '^DUPS ' /tmp/validate_count.txt | cut -d' ' -f2-)
MISS_LINE=$(grep '^MISSING_HREFS ' /tmp/validate_count.txt | cut -d' ' -f2-)
MUSE_LINE=$(grep '^UNCARDED_MUSE ' /tmp/validate_count.txt | cut -d' ' -f2-)
SMMISS_LINE=$(grep '^SITEMAP_MISSING ' /tmp/validate_count.txt | cut -d' ' -f2-)
if [ "$DUP_LINE" != "none" ]; then
    echo "  ❌ Duplicate index card hrefs: $DUP_LINE"
    ERRORS=$((ERRORS + 1))
fi
if [ "$MISS_LINE" != "none" ]; then
    echo "  ❌ Index card hrefs with no file on disk: $MISS_LINE"
    ERRORS=$((ERRORS + 1))
fi
if [ "$MUSE_LINE" != "none" ]; then
    echo "  ❌ Muse stories with no index card: $MUSE_LINE"
    ERRORS=$((ERRORS + 1))
fi
if [ "$SMMISS_LINE" != "none" ]; then
    echo "  ❌ Sitemap article URLs with no file on disk: $SMMISS_LINE"
    ERRORS=$((ERRORS + 1))
fi
if [ "$ERRORS" -eq 0 ]; then
    echo "  ✅ Counts consistent: no dup cards, all hrefs/sitemap URLs resolve, all Muse stories carded"
fi
echo ""

# 7. Sitemap check
echo "=== Sitemap ==="
if [ -f sitemap.xml ]; then
    SITEMAP_COUNT=$(grep -c '<loc>' sitemap.xml || true)
    echo "  Sitemap URLs: $SITEMAP_COUNT"
else
    echo "  ❌ sitemap.xml not found"
    ERRORS=$((ERRORS + 1))
fi
echo ""

# 8. No duplicate nav items
echo "=== Navigation ==="
WRITERS_NAV=$(grep -c "Writers" index.html || true)
# Expected: 1 desktop + 1 mobile = 2
if [ "$WRITERS_NAV" -gt 2 ]; then
    echo "  ⚠️  Found $WRITERS_NAV Writers nav references (expected 2: desktop + mobile)"
    WARNINGS=$((WARNINGS + 1))
else
    echo "  ✅ Nav links clean"
fi
echo ""

# Summary
echo "================================"
if [ "$ERRORS" -gt 0 ]; then
    echo "❌ FAILED: $ERRORS errors, $WARNINGS warnings"
    exit 1
elif [ "$WARNINGS" -gt 0 ]; then
    echo "⚠️  PASSED with $WARNINGS warnings"
    exit 0
else
    echo "✅ ALL CHECKS PASSED"
    exit 0
fi
