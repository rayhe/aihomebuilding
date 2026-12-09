# Research: Muse as holiday returns deadline manager
Date: 2026-12-09. Journalist: Priya Greenwood (everyday life). Slug: muse-holiday-returns-deadline-manager-2026

## Kill test
PASS. Helps a reader use Muse better for a concrete December job (tracking return deadlines across retailers) and decide what to hand the agent (receipts, reminders) vs what stays physical/social (drop-off, asking the giver for an order number).

## Angle
January 31 is the date every headline prints. It is wrong for a large share of gifts. Four retailers, four calendars, and the shortest window (Target Apple/Beats/phones, Jan 8) closes 23 days before the longest (Amazon/Walmart, Jan 31). Muse's job is not the return itself. It is the ledger: receipts in email, gift receipts photographed, one deadline list, nudges at 7 and 2 days. The agent cannot drop a box at Kohl's, cannot conjure an Amazon order number the giver never shared, and cannot turn store credit into cash.

## Sources (primary first)
1. Meta Help Center, "How to manage reminders and scheduled tasks with Muse" (meta.com/help/superintelligence/1484325780075655): one-time and recurring reminders, delivered as messages, timezone-aware, viewable under Assistant icon > Upcoming, cancel/update by asking.
2. Amazon, aboutamazon.com holiday return policy (updated ~Dec 4, 2026): most items bought Nov 1-Dec 31, 2026 returnable until Jan 31, 2027; Apple-branded until Jan 15, 2027; free returns at 10,000+ locations, most no box/label; refund timing gift card 2-3h, credit card 3-5 business days, debit up to 10.
3. Amazon Seller Central announcement: same dates, applies FBA and FBM, standing yearly policy.
4. Happy Returns (UPS company), Returns Happen 2026, via Supply Chain 24/7 and Logistics Management (Nov 25, 2026): retailers expect 19% of 2026 holiday sales returned (up from 17% expected last season); online return rate 18%, in-store 9%, overall 15%; 47% of holiday purchases online (was 43%); 69% of retailers expect more return fraud; fraud 8% of returns. Sample: 2,006 consumers who returned an online purchase in past year + 375 ecommerce pros at US retailers with $250M+ revenue. Directional, large-retailer sample.
5. NRF holiday forecast (Oct 15, 2026, via secondary): Nov-Dec 2026 sales $1.013 trillion, +4.2%. NRF/Happy Returns 2025 baseline: 2025 returns $849.9B, 15.8% of annual sales; 19.3% of online sales returned.
6. Retailer deadline roundups (TheStreet Dec 2, 2026; NY Post Nov 2, 2026; ReturnDays checked Nov 18, 2026):
   - Walmart: bought Oct 1-Dec 31, 2026, return by Jan 31, 2027 (most eligible). Marketplace seller items excluded (30 days). Wireless phones 14 days, major appliances 2 days, protection plans 30 days not extended.
   - Target: bought Nov 1-Dec 24, 2026. Electronics/entertainment (excl Apple/Beats) by Jan 24, 2027 (30 days from Dec 26). Apple/Beats/unlocked+prepaid phones by Jan 8, 2027 (14 days from Dec 26). Most other items keep usual 90 days; Target-owned brands up to a year.
   - Best Buy: bought Oct 30-Dec 31, 2026, return by Jan 15, 2027. Plus/Total members until Jan 31 on purchases through Dec 3. Activatable devices 14 days (Verizon 30), holiday decor 15 days, third-party contract items excluded.
7. Gift-return mechanics (pango.ai checked retailer pages Dec 4, 2026; ReturnDays Nov 18, 2026):
   - Amazon gift return needs 17-digit order number from packing slip/gift receipt; refund as Amazon gift card to recipient; no instant refund for recipients; gifts over $2,000 refund only to purchaser's original payment.
   - Target gift/no-receipt: Target GiftCard with gift receipt; merchandise return card without proof, government ID required.
   - Walmart no-receipt: photo ID + refund verification, gift card at current price, limits on no-receipt returns per person.
   - Best Buy gift in store: store credit at purchase price; without proof may be denied/limited, no sales tax back.

## Original math
- Dollar scale: 19% x $1.013T NRF forecast = $192.5B expected holiday returns. Neither NRF nor Happy Returns publishes this dollar figure; it is our multiplication, labeled as such.
- Per-household: for every $1,000 of holiday buying, $190 is expected to go back. At 18% online vs 9% in-store, the same $1,000 bought online carries $180 of expected returns vs $90 in store, double.
- Gift-received-Dec-25 clock: Target Apple/Beats/phones Jan 8 = 14 days; Best Buy most + Amazon Apple Jan 15 = 21 days; Target electronics Jan 24 = 30 days; Amazon/Walmart Jan 31 = 37 days. Spread between shortest and longest = 23 days. A single "end of January" reminder misses the first deadline by more than three weeks.
- Reminder design: nudge at deadline minus 7 days and minus 2 days. For Jan 8 that means Jan 1 and Jan 6, while most people are still on holiday schedules. That is the argument for setting the ledger up in December, not January.

## Muse setup (actionable)
1. Connect email (read-only is enough) and ask Muse to list November-December order confirmations with retailer, item, price, order number.
2. Photograph paper gift receipts and packing slips as gifts arrive; send to Muse with the giver's name.
3. Ask for one returns ledger with a deadline per item using the retailer table, exceptions flagged (Apple, phones, marketplace sellers).
4. Set two reminders per item (7 days and 2 days before), or one weekly Sunday digest in January sorted by deadline.
5. After drop-off, tell Muse; it tracks refund timing (Amazon gift card 2-3h vs debit up to 10 business days) and flags refunds that never land.

## Limits / counterargument
- Muse cannot do the physical return, show your ID, or ask your aunt for the order number without you approving a message that reveals the return.
- A phone calendar with four dates does most of this for a household with three returns. The agent earns its keep at volume: two kids, four grandparents, marketplace exceptions.
- Deadlines here are retailer-published as of early December 2026; policies can change and category exceptions are long. Verify in the retailer's app before driving.
- Happy Returns sample skews to large retailers and people who already return online purchases; 19% is an expectation, not a measurement.
- We did not test Muse building this ledger end to end; capability claims rest on Meta's help docs (reminders, email connectors) plus the retailer policies above.
- Privacy tradeoff: a returns ledger means Muse sees what you bought, what it cost, and who gave what. Read-only email access limits the blast radius.
