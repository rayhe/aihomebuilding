# Research: muse-approval-fatigue-allow-always-2026
Journalist: Elena Vasquez (Design & UX)
Date: 2026-12-10

## Thesis
Muse's safety story rests on a tap: approve before it sends, buys, or shares. Approval design research says that tap gets weaker the more often it is asked for. Muse's scoped grants (allow once / task / site / always) are the right shape, but "Always allow" is where fatigue hides, and purchases-every-time is the tell that Meta knows it.

## Primary sources
1. Meta, "Muse Is Rolling Out to More People Around the World: Muse Does the Work. You Stay in Control," about.fb.com, published 2026-11-24, updated 2026-12-07. https://about.fb.com/news/2026/11/muse-is-rolling-out-to-more-people-around-the-world-muse-does-the-work-you-stay-in-control/
   - Before sending email or buying, Muse shows exactly what it is about to do and waits for go-ahead. Separate security agent checks actions against granted permissions. Check-in frequency configurable in Settings.
   - Read-only email possible (read without send). Purchases need approval every time. Other tasks: user chooses whether Muse may act without asking each time and how long permission lasts. Each yes covers only what was approved; access revocable anytime.
   - Full record of actions, plans, and approved permissions. Watch/take over web work.
2. Anthropic, "How we contain Claude across products," anthropic.com/research/how-we-contain-claude (read 2026-12-10).
   - Claude Code telemetry: users approved roughly 93% of permission prompts. More approvals seen, less attention paid to each, supervision less diligent over time. Auto mode built to reduce approval fatigue; catches roughly 83% of overeager behaviors before execution.
   - Sandbox (Seatbelt/bubblewrap): 84% reduction in permission prompts. Experienced users auto-approve roughly twice as often as new users, interrupt mid-execution more often.
3. Anthropic, "Making Claude Code safer with sandboxing," anthropic.com/research/claude-code-sandboxing.
   - Permission-based model, read-only by default. Constant approve-clicking leads to approval fatigue, users may not pay close attention, making development less safe. Internal usage: sandboxing reduces permission prompts by 84%.
4. Parasuraman & Manzey, "Complacency and Bias in Human Use of Automation: An Attentional Integration," Human Factors 52(3), 2010, 381-410. PubMed 21077562.
   - Complacency under multiple-task load; found in naive and expert participants; cannot be overcome with simple practice. Automation bias causes omission and commission errors; cannot be prevented by training or instructions; affects individuals and teams. Attention is the central mechanism.
5. Secondary corroboration on grant scopes (allow once / this task / this site / always allow / deny; Settings > Permissions ask modes; Sentinel allow/deny/ask; strict capabilities tied to connector+destination+use): agentcomparison.net guide re-reading Meta help + Sept 8 2026 safety post, and toolkitbox.net checked against Meta pages 2026-12-07. Attribute scope menu to Meta help via these, flag in limitations.

## Original analysis to build
- Attention budget math: if a household agent asks 5 approvals a day, that is 1,825 taps a year; at Anthropic's 93% approval rate only about 128 are no. A control that says no 7% of the time is a filter, not a gate. Show arithmetic, label as illustration using coding-agent telemetry, not Muse data (Meta publishes no Muse approval rate).
- Reversibility ladder table: read (no ask needed), draft/hold (ask rarely), send/message (ask, scoped), share data out (ask, narrow), buy (ask every time, Meta already does). Map Muse grant scopes onto ladder; recommendation: Always allow only where undo exists.
- Design reading (Elena): approval card is a room you are asked to stand in; frequency changes its meaning. Scoped grants move judgment from moment to policy, which is where humans are stronger (plan rejection evidence secondary, skip or attribute carefully).

## Counterargument (full strength)
Asking is still better than not asking: 93% approval may reflect mostly-correct proposals, not inattention; a coding terminal prompt (opaque shell command) is not a consumer card showing recipient, amount, and exact email text; Muse cards carry more context and arrive far less often than Claude Code prompts. Sentinel plus activity log means approval is one layer, not the only layer.

## Limitations
No published Muse approval rate, prompt frequency, or card-level study. Anthropic numbers are vendor telemetry from programmers, method unpublished for 93%. Grant-scope menu sourced via secondary guides reading Meta help. Parasuraman & Manzey predate LLM agents; mechanism transfer is inference.

## Kill test
Helps a Muse user set permissions deliberately (allow once vs always) and judge trust claims. Pass.
