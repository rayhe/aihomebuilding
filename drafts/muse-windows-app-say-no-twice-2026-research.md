# Research: Muse on Windows, say no twice
Slug: muse-windows-app-say-no-twice-2026
Journalist: Jake Kowalski (capabilities, hands-on)
Date researched: 2026-12-16, for Dec 17 publish

## Kill test
Pass. Windows was the missing desktop. Install steps plus the two optional local permissions (files, PC control) are a real decision readers face this week.

## Facts, sourced
- Dec 15, 2026: Meta released Muse for Windows via Microsoft Store; Alexandr Wang announced on X same day (Neowin, Unite.AI).
- Listing: "Muse from Meta", publisher/developer Meta, free, ~323.9 MB, up to 10 Windows devices per Microsoft account, Windows 10 version 19041.0 or higher (incl. Windows 11), x64 and Arm64 (Unite.AI reading Store listing; Neowin; Windows Central via secondary reports).
- Store downloads a small installer you launch manually to finish (Neowin).
- Tasks run in Muse Secure VM (cloud), continue after app closed / PC shut down (Neowin, Unite.AI).
- Two OPTIONAL setup permissions, changeable in settings: (1) find/read/edit files on PC; (2) operate PC: click, type, use apps, screenshots (Windows Central reporting, corroborated by multiple Dec 15-16 reports).
- Store permissions disclosure broader: location, webcam, microphone, contacts, calendar appointments, all system resources; registry/files not cleaned on uninstall (Unite.AI / Online Tech Tips reading listing).
- Approval model: nothing spent/sent/shared without approval; activity log; connector revocation (Unite.AI summarizing Meta listing).
- Meta warning in listing: Muse "may be inaccurate or take unexpected actions" (Unite.AI).
- Oct 7, 2026: Microsoft Windows Experience Blog promised Muse for Windows as native app with MXC (Microsoft Execution Containers) integration; MXC GA on Windows 11 that day.
- Native vs web dispute: Windows Central/Verge call it full/native app, not PWA; Neowin says web-based with WinUI components. Report both, do not settle.
- Muse launched Sep 8, 2026; Mac app followed in September (Neowin / secondary). So Windows arrived 98 days after launch, 69 days after Oct 7 promise (original arithmetic: Sep 8 to Dec 15 = 98 days; Oct 7 to Dec 15 = 69 days).
- Availability: countries where Muse already operates; exact country list for Store app not announced by Meta as of Dec 16 reports (conflicting counts 48/49 + Hong Kong in secondary sources, avoid precise count or attribute).
- Fake lookalike installers/Listings circulated in October before real app (secondary reports citing Thurrott). Advice: verify publisher = Meta.
- Free for most use; Power $20 / Maximum $100 raise usage (established, secondary pricing pages checked Dec 16).

## Angle
Install it. Say no twice. Cloud agent is the product; local file + PC control are optional extras you grant later, one job at a time. Counterargument: local access is the whole point of a desktop app, and declining makes it a browser tab with an icon. Rebuttal: persistence, approvals, connectors live in cloud anyway; grant narrowly when a task needs it.

## Limits
No hands-on Windows install by us. No Meta Windows help page found. Whether MXC containment actually ships in this build unconfirmed. Whether approval cards gate every local click/file edit unconfirmed. Country availability unconfirmed beyond Muse markets.

## Sources
1. Microsoft Windows Experience Blog, Oct 7 2026: https://blogs.windows.com/windowsexperience/2026/10/07/building-windows-for-hybrid-intelligence/
2. Neowin, Dec 15 2026: https://www.neowin.net/news/meta-brings-its-popular-muse-personal-ai-agent-to-windows/
3. Unite.AI, Dec 2026 (Store listing read): https://www.unite.ai/meta-rolls-out-muse-ai-agent-for-windows-with-approval-controls/
4. Microsoft Store listing: https://apps.microsoft.com/detail/9PPFK9B2FP5M (page text did not extract via fetch; details via Unite.AI/Neowin reads of listing)
