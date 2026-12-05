# Research: Muse Does the Grocery Run Now — Three Connectors, Three Different Deals

**Slug:** muse-grocery-run-three-connectors-2026
**Journalist:** Frank DeLuca (productivity systems, life operations)
**Date:** December 5, 2026
**Status:** RESEARCH complete; ready for DRAFT

## Topic
Two days before Thanksgiving, Muse stopped being a grocery-list writer and became a
grocery buyer. On November 24, 2026, Gopuff plugged its whole catalog into Muse with
delivery in as fast as 15 minutes, and Walmart opened its Black Friday deals to Muse
through a new Agent Gateway. They joined Instacart, which connected on September 22,
and Loblaw in Canada (November 18) and Sainsbury's in the UK (November 24). The
grocery run is now four different deals wearing one interface: who picks the products,
who takes the money, how fast it arrives, and what you quietly lose are different on
every path. This article is the comparison nobody has run: the four paths, the real
cost of each, and the rule for which one to use when.

## Kill test
Passes. Groceries are the highest-frequency real-money job most households hand an
agent, and shopping is already the most common use of Muse (Meta Q3 earnings call,
October 21, 2026). The differences between the paths are not cosmetic: one of them
silently drops your loyalty pricing and coupons, one of them stocks about 15% of a
supermarket, and one of them hands product selection to the retailer. A reader who
picks the wrong path pays for it every week. This tells them which path fits which
job, with the math shown.

## Primary sources
1. Business Wire, "Now Muse Can Do the Grocery Run, With Gopuff Delivering in
   Minutes" (November 24, 2026, 9:00 AM EST)
   (businesswire.com/news/home/20261124395632/en/Now-Muse-Can-Do-the-Grocery-Run-With-Gopuff-Delivering-in-Minutes)
   — Gopuff and Meta joint announcement. More than 5,000 products, fresh groceries
   to household essentials; Muse finds what the user needs at the nearest Gopuff,
   builds the order, checks out once approved; delivery in as fast as 15 minutes.
   Connector plugs directly into Gopuff's platform: live inventory, pricing,
   promotions, delivery times from the same systems that run the Gopuff app.
   Gopuff reports 99.5% order accuracy and 24/7 service; new Muse users get free
   delivery on their first three orders. Quote: Alberto Menolascina, Gopuff Chief
   Business Officer: "Millions of people can now get groceries and everyday
   essentials delivered in minutes through Muse, simply by asking." Also the
   "no middlemen, no markups and no substitutions" claim, grounded in Gopuff owning
   its micro-fulfillment centers, assortment, and delivery network.
2. Instacart Help Center, "Shop with third-party AI apps"
   (c.inst.cr/help/section/2893565984/349218736) — the Muse flow, firsthand from
   the vendor: Muse connects to Instacart automatically when you ask for groceries,
   no need to name it; US only; first time, approve the connection and sign in,
   enter delivery address, choose a store; Muse builds the cart from the request,
   items appear in the Instacart app cart in real time; select Checkout and you are
   sent to the Instacart app to confirm delivery details and complete payment.
   Features NOT available for Muse orders: embedded checkout, loyalty and promo
   pricing, coupons, Instacart ads, pickup, replacement preferences, browsing by
   aisle. Delivery only.
3. The Shelby Report, "Gopuff Joins Walmart In Letting Meta's Muse AI Agent Shop
   For Customers" (November 24, 2026)
   (theshelbyreport.com/2026/11/24/gopuff-joins-walmart-in-letting-metas-muse-ai-agent-shop-for-customers/)
   — both November 24 moves in one report. Walmart: Muse connects to the Walmart
   Agent Gateway and passes the shopper's list to Walmart; "Walmart then does the
   shopping, finding products that match your request." Black Friday deals opened
   to Muse. Meta launched Muse in September for US users 18 and older, through its
   own app, muse.ai, and WhatsApp.
4. Progressive Grocer, "Instacart Adds Meta's Muse as Latest AI Grocery Connector"
   (September 22, 2026)
   (progressivegrocer.com/instacart-adds-metas-muse-latest-ai-grocery-connector)
   — Muse joins ChatGPT, Gemini, and Google AI Search as Instacart AI partners.
   Instacart frames the connector as the lightest of its three AI layers: Cart
   Assistant licenses its tech to retailers; connectors are plug-ins that let
   outside AI platforms use Instacart's backend without building a standalone
   shopping experience. Muse is positioned as an on-ramp for first-time online
   grocery shoppers.
5. FMI (Food Industry Association), "Food Industry Facts" (2025 data)
   (fmi.org/our-research/food-industry-facts) — the average US supermarket carries
   33,248 items; average weekly grocery spending per household in the US is $169
   (as of August 2026); total supermarket sales $1 trillion in 2025; 45,575
   supermarkets in the US in 2024.
6. USDA Food Plans, September/October 2026 reports (via Mintquiet and SlickCalcs
   summaries of USDA's Cost of Food at Home reports) — family of four (two adults
   20-50, children 6-8 and 9-11): Thrifty $236.50/week, Low-Cost $260.50,
   Moderate-Cost $321.40/week, Liberal $388.00/week (October 2026: Moderate-Cost
   $1,392.70/month). The USDA plans price food prepared at home only.
7. Meta Q3 2026 earnings call (October 21, 2026, reported by OpenAIMaster and
   FourWeekMBA) — shopping is already the most common use of Muse; more than 10
   million people in the US and Canada had set up the agent within about six weeks
   of launch (also cited by AMD CEO Lisa Su on AMD's Q3 call). Amazon has blocked
   Muse since September 20, 2026, saying continued access by an unauthorized agent
   violates its Conditions of Use.
8. Picked by Robots, "Muse at Walmart, Gopuff and Sainsbury's: what it reads"
   (pickedbyrobots.com/blog/muse-walmart-gopuff-sainsburys-connectors-catalog-guide-cpg/,
   November 2026) — the three-model comparison. Walmart: the retailer does the
   shopping, Muse passes the list, checkout in chat with a card saved in the
   Walmart account, Agent Profile spending limit and purchase approval, no access
   to Walmart shopping history. Gopuff: the agent plugs into the store's own
   systems, live inventory/prices/promotions, checkout in chat after approval.
   Sainsbury's (UK): Muse shops the public website as a customer would, sees the
   same products, prices and offers, checkout through Sainsbury's own checkout;
   shoppers can build a basket around a budget or meal plan using Aldi Price Match
   and Nectar Prices. Debenhams Group similar.

## Original contribution (novel analysis)
1. **Assortment coverage math (our calculation).** Gopuff's 5,000+ products
   against FMI's 33,248 items in the average US supermarket = about 15% of a full
   supermarket's assortment. That is the number that decides what Gopuff is for:
   a top-up and midnight run, not a weekly shop. A household doing the USDA
   Moderate-Cost weekly shop ($321.40/week for a family of four) cannot fit it in
   a 5,000-SKU store. Nobody in the announcement coverage ran this ratio.
2. **The Instacart loyalty gap, priced (our calculation, assumptions shown).**
   Instacart's help page lists loyalty and promo pricing and coupons as
   unavailable on Muse orders. FMI puts average weekly household grocery spending
   at $169. If a household's coupons and loyalty pricing are worth 5% of its
   spend, the Muse-Instacart path costs an extra $8.45/week, or about $440/year,
   versus building the same cart in the Instacart app. At 3% it is $5.07/week,
   about $264/year. The 5% and 3% rates are assumptions, stated as such; the
   $169/week base is FMI's. The point is directional and checkable: whatever your
   loyalty yield is, the Muse path forfeits it, and the forfeit compounds weekly.
3. **Four-path comparison table (novel synthesis from primary sources).** Who
   picks the products (Muse vs. the retailer vs. you browsing as a customer),
   where checkout happens (in chat vs. handoff to the retailer's app), delivery
   speed (15 minutes vs. scheduled delivery windows), and what each path drops
   (loyalty/coupons on Instacart; assortment on Gopuff; product choice on
   Walmart). No single source has published this side by side.

## Facts to use (verified)
- Muse launched in the US September 8, 2026; Canada September 18; Japan
  October 23; Singapore late October; Mexico November 5 (per OpenAIMaster meal
  planning guide). 18 and older.
- Instacart connector announced September 22, 2026. US only, delivery only.
  ChatGPT pays inside chat via Instant Checkout; Muse, Claude, and Gemini hand
  off to the Instacart app for payment.
- Gopuff connector announced November 24, 2026. 5,000+ products, delivery in as
  fast as 15 minutes, 99.5% order accuracy claimed, free delivery on first three
  orders for new Gopuff users via Muse.
- Loblaw became Muse's first Canadian retail partner November 18, 2026; shoppers
  build a basket and check out inside Muse at participating banners.
- Walmart Agent Gateway opened to Muse November 24, 2026, for Black Friday deals.
  Walmart does the shopping from the list Muse passes. Agent Profile spending
  limit and purchase approval; Muse gets no access to Walmart shopping history.
- Sainsbury's joined at the UK Muse launch November 24, 2026; Muse shops the
  website as a customer would; Nectar Prices and Aldi Price Match apply.
- A reported native Instacart cart widget for Muse (Marketplace Pulse founder
  Juozas Kaziukenas, November 3, 2026) has no confirmed launch date; do not plan
  around it.
- User reports: @kartikey_bihani posted that Muse ordered groceries from
  Instacart "without me ever opening instacart"; @arniewatkins: "AI just planned
  my meals and bought my groceries for the week... one message... one confirmation
  click." @benparr: "Muse getting the groceries for a paella right is a high bar:
  ingredients matter." (Built With Muse, 45 real posts.)

## Skepticism / limits (for the article)
- Gopuff's "no markups" claim is Gopuff's own framing of its vertically
  integrated model; it says nothing about whether Gopuff shelf prices match a
  supermarket's. We did not verify shelf-price parity.
- The 99.5% order accuracy rate is Gopuff-reported, not independently audited.
- Instacart's missing-features list is current as published; connectors change
  fast, and the native cart widget report suggests the Instacart path may improve.
  The article must date its claims (December 5, 2026).
- No hands-on test of our own: we did not place a Muse grocery order. The
  article must say so, and must tell the reader to check the cart and the total
  in the retailer's app before paying, because that is where substitutions, fees,
  and the final price live.
- The loyalty-gap math assumes a loyalty/coupon yield (3-5%); actual yields vary
  by household and by store. The calculation is a worked example, not a measured
  average.
- Allergy and dietary stakes: a wrong substitution in a grocery order is a
  health issue, not an inconvenience. The Instacart path offers no replacement
  preferences through Muse, which is the single most important limitation for
  households with allergies.

## Angle / structure
Frank DeLuca voice: methodical, process-obsessed, twenty years of watching
automation promises. Cold open: the 15-minute grocery run at midnight, or the
Tuesday-night "we're out of coffee and oat milk" test. Then the four paths, one
at a time, each with who does what and what it costs. The table. The two
calculations (15% assortment, $264-440/year loyalty gap). The failure modes:
wrong brand, no replacement preferences, the allergy case. The rule: Gopuff for
the top-up, Instacart for the weekly shop only if you accept losing loyalty
pricing (or build the list in Muse and pay in the app with coupons applied
there), Walmart when you want the retailer to choose. Close with the honest
accounting: what we did not test, what could change, and the one check that
matters before every order (open the cart in the retailer's app, read the total).

## Headline options
- "Muse Can Do the Grocery Run Now. Pick the Wrong Store and You'll Pay for It."
- "Your Agent Bought the Groceries. It Left the Coupons Behind."
- "The 15-Minute Grocery Run Is Real. The Weekly Shop Isn't."
