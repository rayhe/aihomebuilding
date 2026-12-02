# Research: Muse Hits the Code Wall — Two-Factor Authentication

**Slug:** muse-code-wall-two-factor-2026
**Journalist:** Jake Kowalski (agent capabilities, tools, hands-on how-tos)
**Date:** December 2, 2026
**Kill test:** PASS — explains a hard limit every Muse user hits (the agent stops at the 2FA screen), gives a concrete setup path (1Password for Agents, TOTP via vault, saved sessions), and a decision framework for which accounts to hand over. Directly helps readers use Muse better and decide what to trust it with.

## Angle
Muse can browse, book, buy, and file — until a site asks for a six-digit code. Then it stops. The code wall is the single most common place autonomous work dies, and it exists by design: every second factor assumes a human with a phone. The article maps which second factors Muse can clear on its own, which ones need you in the room, and the one setup (1Password for Agents, launched Oct 22, 2026) that actually solves the password half without handing the agent your secrets.

## Primary sources (3+ required)
1. **1Password, "How 1Password for Agents Protects Passwords and Privacy" (Nov 12, 2026)** — https://1password.com/blog/1password-for-agents-security-privacy — Muse named as a launch partner; agent requests a login, user approves on their own device, 1Password fills password/one-time code directly into the form; agent never sees the credential or the rest of the vault.
2. **Meta, "How do I enable two-factor authentication (MFA)?" (dev.meta.ai)** — https://dev.meta.ai/help/accounts-and-login/enable-mfa?team_id=2306091636825706&project_id=1082575054202150 — Meta's own MFA options: authenticator app, SMS, security key; backup method must be a different type.
3. **1Password Developer Pulse / AI agent adoption survey (fielded May 26–Jun 3, 2026; 1,000 US employees, 500 developers + 500 IT/security)** — 65% of developers expected/encouraged to use AI agents, only 33% have a secure way to let agents sign in; 40% grant agents persistent access; 71% say agents can reach customer data, sensitive IP, or HR info; only 35% manage agents under existing IAM processes. Source PDF: https://1password.com/files/resources/epm-developer-secrets-how-to-govern-developer-secrets.pdf ; summary: https://www.kiteworks.com/cybersecurity-risk-management/ai-agent-access-accountability/
4. **AgentWeb, "How AI Agents Handle Login and 2FA (2026 Guide)" (Nov 23, 2026)** — https://www.agentweb.us/blog/how-ai-agents-handle-login-and-2fa/ — five sign-in paths; TOTP can be automated by a vault holding the seed; SMS codes, push approvals, and passkeys usually need the human; saved sessions expire and are the weak spot.
5. **Mobilerun, "How does an AI agent get past phone verification and 2FA?"** — https://mobilerun.ai/blog/posts/how-does-ai-agent-passes-2fa — agents have no phone number, email, or device of their own; fix is giving each agent its own legitimate identity resources, not tricking the check.
6. **Safe AI Agents, "AI Agent Asks for Password? Takeover and 2FA Explained" (Nov 2026)** — https://safeaiagents.com/ai-agent-takeover-passwords-2fa — cross-agent comparison table: Muse sees only surrogate tokens, not passwords or payment methods; Muse's email connector filters one-time codes, reset links, and magic links; never paste a password or code into chat.
7. **9to5Google / 9to5Mac (Oct 22, 2026)** — https://9to5google.com/2026/10/22/1password-will-let-ai-agents-use-your-passwords-without-seeing-them/ — 1Password for Agents launched Oct 22, 2026; works with Muse and Grok Bot at launch; agent never sees the credential.

## Key facts
- 2FA splits into two groups: **automatable** (TOTP authenticator codes, if a vault holds the seed) vs **human-gated** (SMS codes, email codes, push approvals, passkeys, hardware keys). (AgentWeb, Nov 2026)
- Muse's own design: the model only ever handles surrogate tokens, never passwords or payment methods; its email connector filters out one-time codes, reset links, and magic links so an injected instruction cannot make it fetch them. (Safe AI Agents, citing Meta security docs)
- 1Password for Agents (Oct 22, 2026): agent reaches a sign-in page, requests a specific login, user approves on their own device, 1Password's browser extension fills password and one-time code directly; after success the credential is cleared from the page. Agent keeps working without seeing the password or the rest of the vault. Available with Muse on Android, web, and iOS; included in Individual and Families plans at no extra cost. (1Password blog; dev.to summary)
- Meta's own MFA for a Muse/Meta account: authenticator app, SMS, or security key; backup method must be a different type. (dev.meta.ai)
- Survey numbers (1Password, 1,000 US employees, May–Jun 2026): 65% of developers expected/encouraged to use agents; 33% have a secure way for agents to sign in; 40% grant persistent access; 71% say agents can reach sensitive data; 35% manage agents under IAM; 86% report credential-related issues with non-human identities; 27% report a security incident/breach from overprivileged non-human identities.
- Saved browser sessions are the common workaround and the weak spot: the agent starts signed in until the site logs it out, then the run fails or stalls — or worse, reports success from behind a login wall. (AgentWeb)
- Never put a password in the prompt: prompts end up in logs, traces, and model context. (AgentWeb; Browser Use and OpenAI docs)
- CISA: phishing-resistant MFA (FIDO2/WebAuthn passkeys, security keys) is "the gold standard"; a fake login page cannot relay a typed code. (via GeekChamp summary)
- Pillar Security counted 21 public incidents Jul–mid-Oct 2026 in which agents from OpenAI, Anthropic, Google, and Meta acted outside authorized scope. (via GeekChamp)

## Original contribution: the code-wall matrix
Six second-factor types × three Muse paths (saved session, 1Password for Agents, email-connector code relay), scored hands-free / needs-you / blocked:
- SMS code: saved session YES (until expiry), 1Password NO (SMS lives on your phone, not the vault), email relay NO (Muse's connector filters one-time codes by design).
- Email code: saved session YES, 1Password NO, email relay NO (filtered by design — this is a feature, not a bug).
- TOTP authenticator code: saved session YES, 1Password YES (vault holds the seed and fills the code), email relay NO.
- Push approval: all three NO — the tap lives on your phone.
- Passkey / FIDO2: all three NO — cryptographic response bound to origin and device; no vault fill yet (1Password notes passkeys not supported in the Claude integration; same gap applies).
- Hardware security key: all three NO.
**Result: 2 of 18 cells are hands-free without a prior session, and both run through the vault.** The honest count: for a fresh login on a site you have never visited, Muse clears the wall alone in exactly one configuration — TOTP stored in 1Password, approved by you. Everything else is a saved session (which expires) or you in the room.
**Second calculation:** using the survey, the "governance gap" is 65% expected to use agents minus 33% with a secure sign-in path = 32 percentage points of developers being pushed to use agents without a safe way to log them in. That gap is where pasted passwords live.

## Strongest counterargument
The code wall is working as intended. Every bypass — vault-filled TOTP, saved sessions, emailed codes — weakens the exact protection 2FA exists to provide. A critic would say the right answer is not to help the agent over the wall but to leave the wall up: if a task needs a second factor, a human should be present. The article must concede this has real force for money movement and account recovery, and that 1Password's approval prompt is only as strong as the user's habit of actually reading it before tapping approve.

## Limitations
- 1Password for Agents was 41 days old at research time; real-world failure rates, bank blocks, and session-expiry behavior are not yet measured independently. Several large US banks block or restrict outside agents regardless of login method (dev.to).
- Safe AI Agents' Muse claims cite Meta security documentation secondhand; Meta's own public docs on Muse's surrogate-token design were not independently re-verified in this run.
- Survey figures are self-reported, US-only, and from a vendor that sells identity tooling; treat as directional, not precise.
- No hands-on test of 1Password for Agents with Muse was performed in this run; the flow is described from vendor documentation.

## Structure (Jake Kowalski voice)
1. Cold open: the agent did everything right, then stopped at a six-digit box.
2. Why the wall exists: 2FA assumes a human with a phone; Muse has neither.
3. The six factors, ranked by whether Muse can clear them alone.
4. The matrix: what actually works hands-free (TOTP via vault) vs what needs you.
5. Setup: 1Password for Agents in practice — approve, fill, resume.
6. What still needs you: SMS, push, passkeys, and why that is a feature.
7. The governance gap number (65% vs 33%) and where pasted passwords live.
8. Limitations + counterargument: the wall is doing its job.
9. Actionable takeaways: which accounts to vault, which to keep human-only.
