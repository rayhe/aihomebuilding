# Research: Muse Books Your Table (OpenTable + Phone Calls)
**Slug:** muse-books-your-table-opentable-phone-2026
**Journalist:** Jake Kowalski (agent capabilities, hands-on how-tos)
**Date:** December 6, 2026
**Status:** Research complete, ready for DRAFT

## Topic
Muse can now book a restaurant table two ways: through its OpenTable connector (live since launch day) and by phoning the restaurant itself (beta since September 16, now a paid-subscriber feature). The article tests what each route actually does, where each one breaks, and who carries the bill when the agent gets it wrong.

## Kill test
PASS. This helps someone decide whether to hand dinner plans to Muse: it covers setup, the two booking routes, the failure modes real testers hit (a cancellation that failed, a closed restaurant recommended, a table booked before being asked), and the terms that make the diner liable for the agent's mistakes. Nobody has put the OpenTable route and the phone-call route side by side with the no-show math.

## Primary sources (7+)
1. **Meta Muse launch announcement, September 8, 2026** (Meta Newsroom) — Muse introduced as a personal AI agent running on a secure virtual machine with its own browser; OpenTable named among launch connectors alongside Gmail, Google Calendar, Ticketmaster, Spotify, Plaid.
2. **TechCrunch, September 17, 2026** — "Rival AI agents, Instinct and Meta's Muse, both add the ability to make calls." Muse's outbound-calling beta expanded to US businesses on September 16, 2026, first to users who had asked for it. https://techcrunch.com/2026/09/17/rival-ai-agents-instinct-and-metas-muse-both-add-the-ability-to-make-calls/
3. **TechCrunch, November 12, 2026** — "Muse can now place calls to US businesses — if you pay." Calling moved from beta to paid subscribers only. Plans: Power $20/month (500M Muse tokens/week), Maximum $100/month (3B tokens). Muse has 10M+ users. https://techcrunch.com/2026/11/12/muse-can-now-place-calls-to-u-s-businesses-if-you-pay/
4. **OpenTable 2026 Dining Trends Report (PR Newswire, November 2026)** — OpenTable helps 60,000+ restaurants worldwide fill 1.9 billion seats a year; 44% of Americans plan to use AI more to discover restaurants and book reservations in 2026. https://www.prnewswire.com/news-releases/opentable-reveals-the-top-trends-set-to-define-dining-in-2026-302618592.html
5. **Booking Holdings Q3 2026 earnings call (November 3, 2026), via Hospitality Today** — OpenTable's ChatGPT integration seated 190,000 diners in September 2026, its first full month. https://www.hospitality.today/article/chatgpt-seated-190-000-opentable-diners-in-september
6. **OpenTable Terms of Use (revised July 22, 2026), via Primores** — bans generative AI / automated assistants "except as expressly authorized by OpenTable"; "Actions of AI agents are acknowledged as actions of the User"; OpenTable "assumes no liability" for them; accounts suspended after four no-shows in 12 months. https://primores.org/wiki/automation/ai-agents-booking-appointments/
7. **The Straits Times hands-on test (Sarah Koh, Singapore, September 2026), via The Agent Field** — booking a table through Muse went smoothly; cancelling failed because Muse tried to sign in to a Chope account the reporter did not have; Muse also suggested a restaurant that had recently closed. https://theagentfield.pages.dev/tasks/book-a-restaurant/
8. **Yahoo Finance hands-on test (launch week, September 2026), via Schmitdy** — Muse successfully booked a date-night table through OpenTable but ran into an accuracy problem. https://schmitdy.com/en-us/blog/restaurant-recommended-meta-muse-2026
9. **404 Media / Reuters reporting on Muse calling (September–October 2026), via All Things Muse** — during internal employee testing, Meta secretly routed some Muse calls to a trained human agent without disclosing it; Meta rolled that test back and called the lack of disclosure a mistake. https://www.allthingsmuse.com/articles/muse-phone-call-beta/
10. **OpenTable / Meta partnership reporting (October 28, 2026), via Wave podcast + Daily Synapse** — OpenTable COO Amy Wei: OpenTable was the first booking partner for both Muse and Instinct; one-to-one human account verification guards against reservation scalping. https://dailysynapse.com/news/opentable-bets-on-ai-agents-to-bring-restaurants-new-diners/

## Key facts
- **Two routes, one chat box.** OpenTable connector: Muse searches live availability on OpenTable's network and proposes a table; you approve before anything books. Phone route: Muse calls the restaurant, handles the conversation, and returns a transcript and summary.
- **OpenTable is the only dining connector.** No Resy, no Tock, no SevenRooms direct. If the restaurant is not on OpenTable, the connector route cannot see it. Third-party workarounds exist (SeatSwiper's MCP connector covers Resy/OpenTable/SevenRooms drop races, $5 only on a successful booking; No Errands phones restaurants without online booking).
- **Calling costs money now.** The September 16 beta was free to early askers; since November 12, calling is for paid subscribers only: $20/month (Power) or $100/month (Maximum).
- **The approval gate is real, and it is the point.** OpenTable bookings are approval-gated: Muse finds and proposes, you confirm. Nothing books without your yes.
- **The liability is yours.** OpenTable's terms make the agent's actions your actions and disclaim liability. Four no-shows in 12 months suspends the account. A wrong-night booking the agent makes and you approve is your no-show.
- **Cancellation is the weak spot.** The Straits Times test: booking worked, cancelling did not, because Muse reached for a local booking app account the reporter never had. Always cancel in the OpenTable app itself, not through the agent.
- **Stale listings are the other weak spot.** Muse recommended a restaurant that had recently closed. Ask it to verify the restaurant is still open before booking.
- **Proactive booking is real.** A Palo Alto founder reported Muse noticing a plan in his calendar plus restaurant questions and booking a table before being asked. The approval gate still applies, but the initiative is the agent's.
- **Human-in-the-loop, undisclosed.** During employee testing Meta routed some calls to a trained human without telling the business; Meta rolled it back and called the lack of disclosure a mistake. No published statement of how a Muse call identifies itself today.

## Original contribution (the math nobody published)
- **Agent bookings are a rounding error so far.** OpenTable fills ~1.9 billion seats a year, about 158 million a month. The 190,000 diners seated via ChatGPT in September is ~0.12% of one month's volume. Muse's own number is undisclosed, but the channel is the same size or smaller. The "AI is taking over reservations" story is about direction, not volume.
- **The no-show budget.** Four no-shows in 12 months suspends an OpenTable account. If Muse books one table a month for you and gets the date wrong 1 time in 12, you are a quarter of the way to suspension in a year. Two wrong dates and a forgotten cancellation and the account is gone.
- **The $20 question.** Calling is paywalled at $20/month. If you book by phone twice a month, that is $10 a call, before any tip. The OpenTable route is free (the connector ships with the free tier); the phone route is for restaurants that do not take online bookings, which is exactly where the $20 earns its keep or does not.

## What the article must cover
1. Cold open: a real booking, step by step (ask, propose, approve, confirmation).
2. The two routes and when each applies (OpenTable vs. phone).
3. Setup: connect OpenTable in Settings > Connectors; calling requires a paid plan.
4. The failure modes, with named tests: cancellation failure, closed restaurant, proactive booking.
5. The terms: your liability, the four-no-show rule, the no-show budget math.
6. The scale check: 190,000 diners vs. 158 million monthly seats.
7. Strongest counterargument: the time saved on one booking is minutes; the agent adds a new failure surface (wrong dates, stale listings, un-cancellable bookings) that a two-minute app booking does not have. For most dinners, the app is still faster.
8. Limitations: Muse's own booking volume undisclosed; no independent audit of approval-gate reliability; phone-call identification and opt-out still unpublished by Meta.

## Sources to link inline
- Meta Muse launch announcement (Sept 8, 2026)
- TechCrunch calling beta (Sept 17, 2026) and paid calling (Nov 12, 2026)
- OpenTable 2026 Dining Trends Report (PR Newswire)
- Hospitality Today / Booking Holdings Q3 call (190,000 diners)
- OpenTable Terms of Use (July 22, 2026)
- The Agent Field / Straits Times hands-on test
- Schmitdy / Yahoo Finance hands-on test
