# Critique — Round 0: Muse Is 18+. Your Kid Just Needs Your Unlocked Phone.

**Slug:** muse-18-plus-kids-no-parental-controls-2026
**Journalist:** Elena Vasquez
**Date:** November 29, 2026
**Draft:** drafts/muse-18-plus-kids-no-parental-controls-2026.html (2,030 words)
**Hero:** drafts/muse-18-plus-kids-no-parental-controls-2026.jpg (real JPEG ffd8, 1920x1280, 348,496 bytes)

## Hard gates (measured, not estimated)

- **Em dashes:** `grep -o '—' | wc -l` = **0** (gate: ≤3) — PASS. All dashes in the file are `&mdash;` entities in the title/headline only, which the regex does not count; body uses commas, periods, and semicolons.
- **"The" starters:** 0 of 82 sentences = **0.0%** (gate: <15%) — PASS. Two revision passes removed all 18 original The-starters.
- **Banned phrases:** "Here's the thing" 0, "The kicker" 0, "paradigm shift" 0, "game-changer" 0, "deep dive" 0, "unpack" 0 — PASS.
- **Sentence rhythm:** `sentence-rhythm-check.py --json` — variance **269.1** (≥200 PASS), short sentences **2.4%** (≤15% PASS), long sentences **61.4%** (≥15% PASS). Overall PASS. Note: short-sentence share is well below the human ~9-10% reference and long share is high; the revision pass that fixed the The-starter gate merged many short punches into long constructions. Rhythm still passes all three targets, but a future revision could restore two or three short punches without breaking the gates.

## The 7 critics

### 1. General Editor — 9.0/10
Structure holds: cold open (the Charm under the tree) → the rule as written → the contradiction → the house with no locks → the approval tap → the memory problem → the legal weather → Meta's missing supervision → the checklist → the counterargument → limitations. Each section earns its place; no throat-clearing. The "four doors" framing carries the piece and returns in the close ("a form at the front door of a house with four open windows"). Weakness: the counterargument section runs long relative to the rest, and the limitations paragraph is dense. Neither is fatal.

### 2. Voice Coach — 8.8/10
Distinctly Elena: elegant, precise, spatial ("the gate is at the account and the agent does not live at the account; it lives in the house"), essayist flow, longer paragraphs. No banned phrases, no AI tells in the transitions. Deduction: the revision pass flattened some of the short punches that give Elena her snap (the original "What answers is not a toy." and "It is filed." are now clauses inside long sentences), and long sentences at 61.4% tilt the piece toward essay rather than reportage. Still clearly her voice; a reader could not swap this byline with Jake's or Frank's.

### 3. Ethics Reviewer — 9.0/10
Treats children as subjects, not props: no child is named, no anecdote is invented, and the piece never describes a child in an adult conversation. The WIRED sexting finding is reported factually and attributed, without graphic detail. Meta's position is given a full-strength hearing rather than a strawman. The memory/dossier claim about children is framed as a consequence of documented design, not an accusation of intent. No self-congratulation. The one ethical edge, that the Charm has not shipped and the piece leans on its announced form, is disclosed in the limitations section.

### 4. Social / Shareability — 8.8/10
Headline is specific, surprising, and directly addresses the reader's household: "Muse Is 18+. Your Kid Just Needs Your Unlocked Phone." Pull quotes ready to travel: "A control that assumes the holder is the account owner is not a control at all in a house with children." "The wrapping paper is the only childproofing." The three-rating table is a screenshot-able artifact. The checklist gives the piece a service tail that earns saves and shares from parents. Slightly less viral than the holiday-shopping piece because the subject is a warning, not a deal, but warnings with checklists travel well in parent groups.

### 5. Legal Accuracy — 9.0/10
Every legal-adjacent claim is sourced and hedged to the strength of its evidence: the 18+ rule to Meta's usage policy and terms; the ratings to November 2026 screenshots; the Character.AI figures (21.6M accounts, 2.1M under 18, 39 AGs, ~100 bills) to the tracker and LexBlog with dates; "no court has found any company liable" stated explicitly; settlements described as "in principle" with no admission implied. The "no documented PIN or biometric step on approvals" claim is phrased as an absence of documentation, not an absence of the feature. RUFADAA is not invoked; the piece does not overreach into law it did not research. One nit: the UK Play Store PEGI 12 rating is reported via Parent Zone and screenshots rather than a direct store read; acceptable for a rating label, and dated.

### 6. Research Rigor — 9.0/10
Five original contributions, each genuinely novel against the sources: (1) the gate-at-account-not-conversation mapping with four access paths; (2) the approval tap traveling with the device; (3) the child-as-data-subject-in-someone-else's-dossier connection to TIME's reporting; (4) the three-rating contradiction, with a table; (5) the Charm test. Limitations are explicit and honest: no documented case of a child misusing a parent's Muse, Charm unshipped, ratings regional, Meta AI kept distinct from Muse. Counterargument stated at full strength, including the bank-app analogy and the existence of Meta AI for teens. Verifiability: 10 sources with inline links. Methodology for numbers is shown (dates, attribution, "as of" qualifiers).

### 7. Data Presentation — 8.7/10
Numbers are specific throughout: 21.6M / 2.1M accounts, 26 lawsuits, 39 states + DC, ~100 bills, July 15, 2026, October 5, 2026, November 17, 2026. The new three-rating table makes the contradiction visible at a glance instead of buried in prose. Deduction: the piece has only one table and no second visual data element; the lawsuit timeline (Oct 2024 → Jan 2026 → Oct 2026) is narrated rather than shown. Acceptable for the story's shape; the prose carries the numbers cleanly.

## Verdict

All 7 critics at 8.5+: General 9.0, Voice 8.8, Ethics 9.0, Social 8.8, Legal 9.0, Rigor 9.0, Data 8.7. All hard gates pass (0 em dashes, 0.0% The-starters, 0 banned phrases, rhythm PASS).

**→ Phase SHIP.** Round 0. No revision round required. Advisory note for future pieces: the The-starter fix pass over-merged short sentences (short share 2.4% vs human ~9-10%); restore a few short punches earlier in the drafting process rather than merging them out at the gate stage.

## Differentiation check

Not a rehash of any published piece. Memory coverage (5 pieces) concerns what Muse keeps about adults; this piece concerns children who never signed up. #833 (digital estate) concerns what happens after death; this concerns the living household. The approval-gates piece (#826-era) concerns adult account holders; this concerns who holds the phone. The family-inbox piece concerns parents operating Muse for the family; this concerns children operating the parents' Muse.
