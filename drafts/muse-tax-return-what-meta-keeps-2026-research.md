# Research: Before You Hand Muse Your Tax Return, Read the Four Documents That Decide What Happens to It

- **Slug:** muse-tax-return-what-meta-keeps-2026
- **Journalist:** Catherine Chen (privacy, security, data practices, policy)
- **Date:** December 1, 2026
- **Angle:** Muse's most useful financial trick — read my whole return and tell me what it means — is also the moment you hand Meta's agent the single most complete file of your financial life. Meta's own documents decide what happens to it next, and they are more specific, and more gappy, than the launch pitch suggests.

## Kill test
Passes. A reader deciding whether to upload a tax return, bank statements, or a brokerage export to Muse gets a concrete answer: what Muse can extract, what Meta keeps, what it trains on, what deletion does and does not do, and the five settings to change first. This is a trust decision about real work, not a feature tour.

## The pitch vs. the paperwork
- Launch (Sept 8, 2026): Muse runs on Muse Secure VM, a dedicated isolated cloud computer per user; a separate Sentinel agent approves anything that reaches the internet; credentials live in a Secure Credentials Store Muse itself cannot see; Muse asks before sensitive actions and shows a full audit trail; Muse "doesn't share a person's conversations or the data in their VM with Meta's ad systems." Confidential VM — encrypted with a key only the user holds, so not even Meta can access it — promised "later this year."
- The gap the pitch leaves open: until Confidential VM ships, Meta can access VM data when it decides it needs to, to support, secure, or operate the service. Meta's own help page does not promise otherwise.

## The four governing documents (original contribution: the audit)
Four separate documents govern one upload, and no single one tells the whole story:
1. **Muse Privacy Policy** (effective Nov 16, 2026) — lists four kinds of information Muse collects: interactions (messages, voice, photos, messages Muse sends on your behalf, "including information about you or others"); files and stored information (uploads, artifacts, goals, memories, scheduled tasks, MEMORY.md); information from Connectors and devices (emails, calendar events); activity and metadata (features used, sites visited, actions, transactions, timing).
2. **Muse Supplemental Terms** — the license grant: a non-exclusive, transferable, royalty-free, worldwide license to host, use, distribute, modify, copy, perform, translate, and create derivative works of your content, to provide, maintain, secure, and improve Muse, plus a license to use content to improve "AI at Meta," with an opt-out in Settings under Data Controls. Liability capped at $250; disputes go to individual arbitration in California with a 30-day mail-in opt-out. Users are "solely responsible for the actions Muse takes" on their instructions.
3. **Meta Privacy Policy** — the company-wide policy that sits behind the Muse-specific one.
4. **Meta AI Terms of Service** (effective May 13, 2026) — "Do not share information that you don't want the AIs to use and retain." Human review "may be automated or manual (human)," including "through third-party vendors in some instances." Deleting a chat "may not delete our copy."

## What the documents actually say, counted
- **Training is ON by default.** "This setting is on when you first use Muse." Toggle: Settings > Data Controls > "Help improve our AI models." Turning it off also applies to previous interactions — better than most opt-outs. When on, Meta strips "certain categories of personally identifiable information like names, email addresses, phone numbers and Social Security Numbers" and disassociates interactions from the account. Note what stripping does NOT cover: dollar amounts, deduction categories, employer names, investment holdings, marginal rates — the financial facts themselves are not PII in the stripped list.
- **No retention period stated.** Neither the Muse Privacy Policy nor the help pages give a retention period for what Muse stores. (Verified by two independent reads, heyhermes Nov 22, 2026; notis.ai.)
- **Deletion is not forgetting.** Meta warns Muse "may still remember information it learned from what you deleted." You can view, edit, download, and delete what it stores — but the memory file is a summary, and summaries persist.
- **Your inbox is full of other people.** Meta has a help page for non-users: information about them reaches Muse when you connect apps or share documents, or when someone emails your Muse address. Meta says it does not link that to a Meta account and does not sell it — but that information "may be used to improve its AI models, depending on the Muse user's setting." The training switch is not only about you.
- **Ads: no, with a footnote.** Muse does not share conversations or VM data with Meta ad systems — but "when Muse browses the internet, it will appear as your activity," so a site Muse visits for you can retarget you on Instagram. And since Dec 16, 2025, Meta AI chats have shaped ads outside the EU, UK, and South Korea (Meta AI, not Muse — the distinction matters and Meta does not make it easy to track).
- **Contrast that matters:** the Meta AI assistant gives US users NO training opt-out at all (EU/UK users can object via a form). Muse's toggle exists only for Muse. Two products, two rules, one company.

## What a full return actually gives the agent (worked example)
A 165-page draft return contains, in one file: AGI, federal effective rate, marginal rates (ordinary vs. long-term gains), itemized deductions (Schedule A), charitable giving, state tax, K-1s, and dependents' details. An agent that has read it can answer, without asking again: your marginal rate on the next dollar of income, what a deduction is actually worth after tax, whether a membership is deductible, and what your advisor's proposal costs after tax. That is the genuine capability — and it is also the complete inventory of what the training set receives if the toggle stays on. The useful part and the exposed part are the same file.

## The five things to do before uploading a financial document
1. Settings > Data Controls > turn OFF "Help improve our AI models" — and confirm it applies retroactively.
2. Read MEMORY.md after the session: check what the agent distilled into durable memory (rates, balances, account numbers) and delete what should not persist.
3. Upload a redacted copy when the task allows it: the agent needs the numbers, not the Social Security number or the account numbers. Meta strips SSNs from training data, but the file on the VM still contains them until you delete it.
4. Disconnect or narrow Connectors you are not using for this task — Plaid bank feeds and Gmail are the two that turn one document into a live financial feed.
5. Ask Muse to show its audit trail for the session and download your data copy (Settings > Data Controls) so you know what exists to delete later.

## What this article does NOT prove
- No independent test of whether Meta's PII-stripping actually removes financial identifiers from training data; the claim is Meta's, unverified.
- Confidential VM has no ship date beyond "later this year" (announced Sept 8, 2026; still unshipped as of Dec 1, 2026).
- No evidence either way on whether staff access to VMs has ever been used for a specific user's financial file.
- The $250 liability cap and arbitration clause are from secondary summaries of the Supplemental Terms; the article should quote the terms as summarized, not as independently verified line-by-line.

## Sources (primary first)
1. Meta, "Introducing Muse: The World's First Personal AI Agent Built for Everyone," about.fb.com, Sept 8, 2026 — https://about.fb.com/news/2026/09/introducing-muse-personal-ai-agent/
2. Meta Help Center, "How Muse handles your privacy, safety and security," meta.com — https://www.meta.com/help/superintelligence/1047255454427887/
3. Muse Privacy Policy (effective Nov 16, 2026), as read and quoted by Hey Hermes, Nov 22, 2026 — https://www.heyhermes.app/guides/meta-muse-privacy
4. Notis, "Meta Muse Privacy: What Meta Can See, Keep and Train On" (settings paths quoted from Meta's help center as of Oct 2, 2026) — https://www.notis.ai/blog/meta-muse-privacy/
5. Jazz Security, "Is Meta AI safe for company data? Terms checked Nov 2026" (Meta AI Terms of Service, effective May 13, 2026) — https://jazz.security/dlp-explained/dlp-basics/is-meta-ai-safe-for-company-data/
6. Lab51, "Meta Muse Personal AI Agent: Features, Security and Pricing" (pricing: Power $20/mo, Maximum $100/mo; bug bounty up to $300,000) — https://lab51.io/meta-muse-personal-ai-agent-features-security-and-pricing/
7. GenDigital Agent Trust Hub, Muse AI report (46/100, C tier) — https://ai.gendigital.com/app/muse-ai

## Prior site coverage to avoid repeating
- muse-health-data-deal-2026 (health data); muse-small-business-data-trains-models-default-2026 (training default for business data); muse-memory-what-it-keeps-2026 (memory); muse-subpoena-agent-memory-2026 (legal process); muse-secure-vm-attack-surface-2026 (VM security). This piece is distinct: it is the four-document audit plus the worked financial-file example, not a repeat of the training-default or VM-security angles.
