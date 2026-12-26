# Research: muse-two-brokers-approval-gate-2026
Journalist: Catherine Chen (privacy, security, data practices)
Date: 2026-12-26. Publish target Dec 27 as #861.

## Angle
Two trading connectors landed in Muse within three days: Robinhood Dec 17, Coinbase Dec 20.
Both require approval on every trade through Muse. Designs differ where it counts:
Robinhood walls trades into a dedicated Agentic account holding only deposited funds;
Coinbase connects to your existing account and relies on approval plus user-set guardrails.
Original contribution: side-by-side audit of the two safety designs (blast radius,
approval gate, data exposure, what is unpublished), plus the word "currently" in
Robinhood's approval promise and Grok Bot's opt-out as the tell for where this goes.

## Primary sources
1. Robinhood newsroom Dec 17, 2026: https://robinhood.com/newsroom/robinhood-muse-chatgpt-grokbot/
   - Muse connector + ChatGPT/Grok Bot plugins to Trading MCP (launched May 2026)
   - Dedicated account only; agents access only deposited funds
   - All Muse/ChatGPT agentic trades "currently require human approvals"; Grok Bot users choose
   - 250,000+ Agentic Trading accounts since May; 100M+ agent tool calls/day
   - Equities, options, crypto; scans, watchlists, earnings, SEC filings
   - Disclosures: possible loss of entire investment; Robinhood does not control/supervise/audit
     third-party agents; data leaves Robinhood security environment once shared; user assumes risk
2. Coinbase blog Dec 20, 2026: https://www.coinbase.com/blog/coinbase-muse
   - Portfolio questions, prices, request trades in chat; approval every time, no exceptions stated
   - US customers only; connect via Coinbase sign-in, password never shared with Muse
   - Guardrails set inside Coinbase, only user can update; part of Coinbase for Agents
   - No segregated account mentioned; no asset/order-type/transfer detail published
3. All About Muse Dec 25, 2026 hands-on: https://allaboutmuse.com/news/muse-new-connectors-december-25/
   - Coinbase spotted in Finances category Dec 25 among 10 new connectors; author connected own account
   - Robinhood card (Dec 19): Muse accesses account balances, trades, transaction history
     (https://allaboutmuse.com/news/muse-robinhood-connector/)
4. The Paypers Dec 23, 2026 (secondary confirmation of both launches + approval rule):
   https://www.thepaypers.com/crypto-web3-and-cbdc/news/coinbase-launches-connector-in-metas-muse-ai-assistant

## Kill test
Helps a reader decide whether to connect a brokerage to Muse, and how (fund a walled
account small, set guardrails, read approval screens). Pass.

## Limits / unknowns
- No hands-on trade executed by us; approval-screen contents from vendor + one user report.
- Coinbase guardrail defaults (per-order/daily caps) not in the Muse post.
- Whether approval gates survive is policy, not law; Robinhood says "currently".
- No published error/undo policy for a misapproved agent trade at either firm.
