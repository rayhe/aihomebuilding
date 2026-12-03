# Critique — Round 0: Muse Remembers Everything. Deleting the Chat Does Not Delete the Lesson.

**Slug:** muse-memory-what-it-keeps-forget-audit-2026
**Journalist:** Catherine Chen
**Date:** December 3, 2026
**Draft:** 14,893 bytes, 81 sentences, ~1,760 words body text

## Hard gates (regex is source of truth)
- Em dashes: **0** (limit 3) — PASS
- "The" starters: **1 of 81 (1.2%)** (limit <15%) — PASS
- Banned phrases ("Here's the thing", "The kicker", "paradigm shift", "game-changer", "deep dive", "unpack"): **0** — PASS
- Sentence rhythm script: **PASS, exit 0** — variance 356.7 (target ≥200), short 13.4% (target ≤15%), long 41.5% (target ≥15%)

## The 7 critics
1. **General — 8.8.** Cold open works (direct instruction to open your own file), structure follows the story, table carries the argument. Docked for length: ~1,760 words runs past the guide's 800–1,200 deep-dive range, and the "Count it honestly" sentence was clunky before the fix.
2. **Voice — 9.0.** Distinct Catherine Chen: sharp, legal-minded, dry ("your mother-in-law", "Read the table the way a lawyer reads a contract"). Varied rhythm, no banned phrases, no AI tells.
3. **Ethics — 9.0.** Third-party profiling (people who never signed up) handled seriously; no self-congratulation; gives Meta credit where due (readable MEMORY.md, retroactive training opt-out).
4. **Social — 8.7.** Strong headline; the Meta quote ("After you delete something from Muse, Muse may still remember information it learned from what you deleted") is the pull quote. Slightly long for skimming.
5. **Legal — 8.6.** Meta quotes verified firsthand from the Help Center (read Dec 3). Careful attribution throughout ("reportedly", "Meta says"). Docked because the TIME citation links to time.com's homepage, not the article URL — the article is paywalled and no direct URL surfaced in search; byline (Harry Booth) added during this round from corroborating coverage.
6. **Rigor — 9.0.** Original contribution present (delete-button audit: 4 of 6 categories have a direct delete path, 2 depend on forget best-effort or reset). Explicit limitations section, strongest counterargument at full strength, methodology shown.
7. **Data Presentation — 8.8.** Clean six-row table from Meta's own data; Active Memory figures (90% vs 76%, 67%, 2.4x) all caveated as Meta's own untested numbers. "Count it honestly" list-in-sentence fixed during this round.

**Average: 8.84. All 7 at 8.5+, all hard gates pass → SHIP.**

## Fixes made during this round (before scoring final)
- "Count it honestly" sentence reworded for grammar ("direct delete path for messages, goals..." instead of a bare appositive list).
- TIME citation gained reporter byline (Harry Booth), corroborated by explainx.ai summary of the TIME investigation.
- Gates re-run after both edits: em dashes 0, banned 0, "The" 1.2%, rhythm PASS (variance 356.7, short 13.4%, long 41.5%).

## Known remaining weaknesses (accepted, documented in article)
- TIME findings verified via TIME RSS summary + WIRED/Medianama corroboration, not a firsthand read of the paywalled full text.
- No hands-on test of the forget skill's completeness; "to the best of its ability" is Meta's phrasing and the gap is unmeasured.
- Meta publishes no backup retention window, so deleted-data persistence in backups is stated as unknown, not estimated.
- No direct TIME article URL available; citation links to time.com homepage with full title, author, and date.
