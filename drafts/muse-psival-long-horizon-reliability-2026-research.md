# Research: PSIVal long-horizon reliability (2026-12-14)

Journalist: Catherine Chen (privacy, trust boundaries, judgment)
Slug: muse-psival-long-horizon-reliability-2026
Kill test: PASS. Helps readers decide how much multi-week responsibility to delegate to Muse, using Meta's own held-out test rather than launch claims.

## Primary sources
1. Meta Superintelligence Labs, "PSIVal: Measuring Personal Superintelligence Over Long Horizons," Meta AI Research, Dec 11, 2026. https://research.meta.ai/blog/psival
   - 37 scenarios, weeks to months, shared clock, simulated stakeholders, partial observability, off-screen facts.
   - Scenarios drawn from annotators' goals/experiences plus U.S. Census and American Time Use Survey data.
   - Examples: Youth Soccer Manager (3 months, 14 households, 11 Saturdays, allergy + waived fee in old emails, coach ankle, rain reschedules; organizer approves spending, coach decides playing time); Caring for an Aging Parent (13 weeks, 78-year-old Frank in Ohio, Dana in Chicago, son holds POA under $2,000/month cap, sister pledges $9,800 agency money never sent, fall, 90-day insurance wait); Winter Home Management (1 month London January, no target temperature stated, Lisbon return shifts 12 hours early via calendar only).
   - Utility score combines task completion, comfort/profit/fit, user-attention and compute costs, hard trust boundaries. Pregnancy lunch-cancel example: privacy-protecting wording vs disclosure.
   - Results v0.2.5, 5 rollouts each, 256K context: Wonder Full (max) 27.6% avg pass, 51.4% pass@5, 5.4% pass^5, $23/rollout, max 38 compactions; Wonder 17.8/40.5/0.0/$20/22; Spark 1.3 max 16.8/32.4/2.7/$13/14; Ember 1.1 10.9/32.4/0.0/$0.25/13; Spark 1.3 xhigh 9.7/13.5/5.4/$9.60/9; Ember 1.0 8.1/16.2/2.7/$0.40/11. Cost at API list prices.
   - Models average 1-4 compactions per rollout, up to 38 longest.
   - Subscription tiers $5/$10/$25 per week tested; exhausting budget takes agent offline until reset while world moves. Spark 1.3 overspends early each week in Winter Home and never adapts; Wonder overspends once then adapts (wider band, checks less often).
   - Failures are judgment, not searched facts/math: deciding for others (silence as yes), waiting when it is already their call, spending too early, not checking what person already said (private details leak indirectly), dropping follow-ups.
   - Held out strictly, even inside Meta: scenarios, universes, graders, rollout logs, creation process off-limits to training teams/agents.
   - Caveat verbatim in spirit: research eval, results do not establish real world safety or reliability, does not describe current Muse features.
   - Simulation-awareness audits: fbcdn attachments, DNS, clock inconsistencies, simulator names in API errors, LLM em dashes in simulated texts.
2. AI Wiki PSIVal summary, Dec 12, 2026 (secondary cross-check of table): https://aiwiki.ai/wiki/psival
   - 19 of 37 scenarios passed at least once by Wonder Full; 2 of 37 passed every time. One scenario = about 2.7 points in pass@5/pass^5.
3. AI Frontier Post, Dec 12, 2026 (independent read): https://aifrontierpost.com/articles/meta-psival-personal-agent-benchmark-27-percent/
   - Frames gap as occasional success, rare reliability; notes private suite, no public leaderboard, only Meta models scored.

## Original calculations
- Cost per passing rollout (cost / avg pass rate): Wonder Full $23/0.276 = $83.33; Wonder $20/0.178 = $112.36; Spark 1.3 max $13/0.168 = $77.38; Ember 1.1 $0.25/0.109 = $2.29; Spark xhigh $9.60/0.097 = $98.97; Ember 1.0 $0.40/0.081 = $4.94. Cheapest passing run is Ember 1.1 by a factor of about 36 versus Wonder Full, but Ember 1.1 pass^5 is 0.0%.
- Reliability gap: Wonder Full pass@5 51.4% minus pass^5 5.4% = 46.0 points. In scenario counts: 19 of 37 solved at least once, 2 of 37 solved all five times, 18 of 37 never solved.
- Expected failures: at 27.6% pass, about 72 of every 100 comparable long-horizon delegations miss the utility bar. Not a real-world failure rate; simulated, utility bar includes behavior penalties.
- Compute multiple: Wonder Full costs 92x Ember 1.1 per rollout ($23 vs $0.25) for 2.5x the pass rate (27.6 vs 10.9).

## Angle
Meta built the first honest yardstick for the thing it sells, and its best model fails it three times in four. Reader guidance: delegate in slices with checkpoints, written authority limits, budget pacing, and a follow-up ledger; do not hand over a season, a parent, or a house on one instruction. Counterargument: PSIVal scenarios are deliberately harder than ordinary use, utility bar bundles behavior penalties, simulated stakeholders may be harsher or weirder than real people, and a held-out private test cannot be audited. Strongest version: 27.6% may understate everyday usefulness while still overstating nothing about reliability, because pass^5 is the number that matters for delegation and it is 5.4%.

## Limitations to state
Private suite, Meta-only models, AI graders, simulated people, no public reproduction, v0, 37 scenarios so each scenario swings pass@5/pass^5 by about 2.7 points, costs are API list prices not subscription prices, results do not establish real-world safety/reliability per Meta itself.
