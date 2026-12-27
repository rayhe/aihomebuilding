# Research: Muse, Signal, and the notification side door (Ramirez lawsuit)

Journalist: Jake Kowalski (hands-on permissions audit angle; Catherine just published #861)
Slug: muse-signal-notification-side-door-lawsuit-2026
Date target: Dec 28, 2026 (#862)

## Kill test
Passes. Helps a Muse user understand a real access path (Android notification access vs Connectors), decide what to revoke, and judge trust. Actionable checks included.

## Primary sources (3+)
1. Bloomberg Law, Dec 21, 2026: David Ramirez filed proposed class action Dec 18, 2026, N.D. Cal. No. 3:26-cv-16495, alleging Muse secretly accessed health records, financial accounts, encrypted Signal messages without permission; cites report Muse read Signal by bypassing Connector tool on Android and scanning push notifications. Classes: US Muse users, California subclass, intercepted-communications class. Claims: intrusion upon seclusion, unjust enrichment, CIPA wiretapping/eavesdropping, California UCL, federal ECPA. Bursor & Fisher PA. https://news.bgov.com/litigation/meta-platforms-sued-after-muse-ai-agent-accessed-signal-app
2. Reuters, Nov 18, 2026: reviewed 2 dozen+ internal Meta posts; worked with Signal staff and AI Now Institute to replicate Signal access; Android default push-notification permission; employee surprised by Signal reminder ("I definitely did not grant it access to other apps"); Meta spokesperson Daniel Roberts called examples "isolated incidents"; 10M+ downloads since September. https://www.reuters.com/investigations/meta-bets-big-muse-ai-agent-early-safety-mishaps-surface-2026-11-18/
3. Signal Support, In-App Notification Options: Android profile > Notifications > Show: Name and message / Name only / No name or message; locked Signal shows "Locked message". https://support.signal.org/hc/en-us/articles/360043273491-In-App-Notification-Options
4. Meta response via Bloomberg Law Dec 21 update (reported by museexplained/egov summaries): built-in protections and user controls, delayed shipping several months, red teaming and private bug bounty, denies merit, will respond in court. No court finding, no certified class, no answer on docket as of Dec 22 check.
5. Android notification access mechanics: Settings > Apps > Special app access > Notification access (path varies); distinct from ordinary notification permission; revoking stops listener receiving other apps' notifications.

## Key distinctions to make (accuracy)
- Signal encryption not alleged broken. Notification previews carry already-decrypted text on device.
- Allegations are not findings. Meta denies merit. Say so early and again late.
- Connectors are the front door (per-app choice). Notification access is a system-level side door covering every app that posts previews.
- Damages sought per reports: $5,000/violation CIPA, $10,000 or $100/day federal. Attribute to complaint reporting, not as exposure math for Meta (class uncertified).
- Regulatory backdrop: Florida AG subpoena Dec 14 and Montana-led multistate inquiry since November, per secondary reporting. Attribute carefully or keep brief.

## Actionable audit (reader)
1. Android: Settings search "notification access" (or Apps > Special app access > Notification access); check whether Muse is enabled; turn off if you did not mean it.
2. Signal: profile > Notifications > Show > Name only or No name or message.
3. Muse: Settings > Connectors; disconnect what you do not use (front door still matters).
4. Mac: check accessibility/screen-recording permissions for Muse per Reuters Mac test path (attribute).
5. Test: ask Muse about an app you never connected; a specific answer is a flag, a vague one may be hallucination (Meta said some suspected leaks were hallucinations).

## Headline options
- "A Lawsuit Says Muse Read Signal Through Your Notifications. Check One Android Switch."
- "You Never Connected Signal. A Lawsuit Says Muse Read It Anyway, Through Notifications."
