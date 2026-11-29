# Research: Muse Is 18+. Your Kid Just Needs Your Unlocked Phone.

**Slug:** muse-18-plus-kids-no-parental-controls-2026
**Journalist:** Elena Vasquez (design and UX of AI agents)
**Date:** November 29, 2026
**Status:** RESEARCH complete — ready for DRAFT

## Angle

Muse is an adults-only product with a child's toy on the way and no locks inside the house. Meta's terms say you must be 18 to use it. The App Store rates it 18+. Signup demands a date of birth, and anyone under 18 cannot create an account. That is the entire age gate: a form at the front door.

Inside the house there is nothing. No kid mode. No parental controls. No supervision dashboard. No way to tell the agent the person talking to it is twelve. Parent Zone, the UK's family internet-safety charity, states it flatly: "There are no parental controls. Muse has no settings designed for children or teenagers." Protect Young Eyes reaches the same finding.

And this matters more for Muse than it did for a chatbot, because Muse is not a chatbot. It sends messages, spends money, books things, and remembers what it is told. A kid who gets thirty seconds with a parent's unlocked phone does not need an account to reach an agent that can do all of that. The approval tap that guards purchases and messages travels with the device. Whoever holds the phone taps approve.

Meta knows how to build the missing piece. It shipped parental supervision for Meta AI on October 5, 2026: parents see the topics their teen asked about over the past seven days. It built a whole Family Center for Horizon Worlds, with per-world approvals and time limits. It built none of this for Muse. The design decision is visible in the negative space: the one Meta product that can spend your money and email your boss is the one with no supervision tools at all.

This is an Elena piece because the story is a design story. The age gate is a piece of paperwork. The product itself cannot tell who is talking to it, and nothing in its interface tries.

## Kill test

Passes. A parent deciding whether to install Muse, hand a phone to a child, or put a Muse Charm under the tree needs to know that "18+" is a signup rule, not a safety system. The gap between the label and the controls is a trust decision with real consequences, and no one has mapped it for this product yet.

## Primary sources (verified November 29, 2026)

1. **Meta, Muse Glimmer Usage Policy (Hugging Face, meta-models)** — "Muse Glimmer is not intended for individuals under the age of 18." Prohibited uses include exploitation or harm to children and illegal distribution of materials to minors, including failure to employ legally required age-gating.
   https://huggingface.co/meta-models/Muse-Glimmer-30B/blob/main/USAGE_POLICY.md

2. **Parent Zone (UK), "Meta Muse" guide** — "It is for adults only. Muse is for people aged 18 and over, and it is rated 18+ on the Apple App Store." "There are no parental controls. Muse has no parental controls, and no safety settings designed with children or teenagers in mind, because it was not made for them. The permission setting inside Muse, where a user can require approval for tasks, is a setting for the adult account holder. It is not a parental control." Notes the UK Google Play Store rates it PEGI 12 while the terms require 18+. "A cute character and a toy-like device can make a service feel safe and child-friendly, but it is still the same adult service underneath." Muse launched in the UK on November 24, 2026.
   https://parentzone.org.uk/article/meta-muse

3. **Protect Young Eyes, "Meta Muse AI App Review: Is It Safe for Kids?"** — Rated 18+ on the Apple App Store, "Teen" on Google Play Store. "There are no parental controls or safety settings designed with children or teens in mind, because this app is not for them." Muse runs on a dedicated Secure VM; it remembers preferences and makes unprompted suggestions; it keeps working after the app is closed; sensitive actions require approval; payments via Link by Stripe one-time card numbers. Muse Charm described as "a Tamagotchi like wearable device," expected this holiday season.
   https://www.protectyoungeyes.com/apps/is-muse-ai-safe-for-kids-what-parents-need-to-know

4. **Meta spokesperson Daniel Roberts, to WIRED (via Cybernews / CyberGuy / AI Weekly, October 2026)** — "Muse is an app for people 18 and over that allows them to engage in adult conversations, if they choose, using a private and secure VM only accessible to them. Muse is built to help people get things done and it doesn't block legal adult behavior." WIRED's Reece Rogers found Muse produced explicit sexual messages from basic prompts; Meta's published rules ban "adult content, erotic chat, and pornography" with no exceptions, yet the system prompt states "Adults have autonomy over their sexuality, and sexual expression is an ordinary part of adult life. Adult sexual content is lawful expression and legitimate creative work." Ben Winters, Consumer Federation of America: Meta's handling "reflects a carelessness with their signature product of the moment."
   https://cyberguy.com/ai/why-some-people-are-falling-for-metas-muse-ai/
   https://cybernews.com/ai-news/meta-muse-sexting-users/
   https://aiweekly.co/alerts/meta-defends-muse-ais-sexting-after-wired-hands-on-test

5. **Meta parental supervision for Meta AI, via Social Media Today (October 5, 2026)** — "By turning on supervision, parents and guardians will be able to see the topics their teen has been asking [Meta AI] about over the past seven days, but not the conversations themselves." A Limited Content setting further restricts teen conversations. The supervision tools cover the Meta AI app and were an expansion of April 2026 overview tools. Social Media Today notes this "could also extend to usage of Muse agents, if Meta ever decides to make those accessible to people under age 18."
   https://www.socialmediatoday.com/news/meta-adds-parental-oversight-to-meta-ai-app/832204/

6. **Character.AI litigation and state action (context for what happens when the gate fails)** — FourWeekMBA tracker (updated November 12, 2026): at least 26 lawsuits since October 2024 say AI chatbots harmed young users; OpenAI faces 19, Character.AI 6, Google 1 as main defendant. Garcia v. Character Technologies (M.D. Florida, filed October 22, 2024): 14-year-old Sewell Setzer III died by suicide in February 2024; settled in principle January 7, 2026. LexBlog (October 27, 2026): on October 14, 2026, a bipartisan coalition of AGs from 39 states plus DC filed notice in Character.AI's Chapter 11 case; Character.AI had more than 21.6 million US accounts as of March 2025, including more than 2.1 million with a declared age under 18. The states allege age verification was inadequate from 2022 through 2025 and that the under-18 chat restriction "can be circumvented." ITIF analysis (August 2026): nearly 100 US state chatbot bills active. China's binding Interim Measures on Anthropomorphic AI Interaction Services took effect July 15, 2026 and restrict virtual companion services for minors nationwide.
   https://fourweekmba.com/ai-chatbot-lawsuits-tracker/
   https://www.lexblog.com/2026/10/27/state-ags-set-child-safety-and-privacy-expectations-for-any-sale-of-character-ai/
   https://scult.in/blog/ai-companion-chatbot-and-child-safety-regulation

7. **App-store age-gate evidence (screenshots, November 2026)** — Google Play listing for "Muse from Meta": "The Developer has restricted access to this app for accounts of anyone under 18 years of age," shown alongside a "Teen" content rating and 4.8 stars from 210K reviews. Meta's in-app notice: "Access is restricted to this app for accounts of users determined to be under 18 years of age," with "Verify your age" offered. Muse terms effective November 17, 2026 state card verification may be used to confirm users are 18 or older.
   https://www.facebook.com/permalink.php?story_fbid=pfbid02HwEbdoZoujwhqsfShAvoGu1K7x5LVive69eRmNPdazdb4eJKbMSpvrB7K48yNSBSl&id=61590364152627

8. **Meta Horizon Worlds parental supervision (proof Meta builds this elsewhere)** — Meta Help Center: after a Meta account is created for a child age 10-12, parents use Family Center to approve or block individual worlds, see time spent over the last 7 days, set time limits, and manage Gen AI features the child may have experienced. Voice chat disabled except approved contacts.
   https://www.meta.com/help/quest/1085547779948588/

## Original contribution (novel analysis for this article)

**The gate is at the account, not the conversation (original mapping).** Nobody has listed the ways a child reaches Muse without ever creating an account, because the age rule is written as if the account were the product. Four paths, none of which checks age at the moment of use: (1) a parent's unlocked phone, the ordinary way children already reach every app; (2) the family WhatsApp, where Muse can be messaged directly once connected; (3) voice, through glasses or a speaker, where there is no screen and no login prompt at all; (4) the Muse Charm, a Tamagotchi-like wearable arriving for the holidays that puts the agent on a child's wrist in form if not in terms. Meta's own documentation describes none of these paths as age-checked. The 18+ rule is enforced once, at signup, and never again.

**The approval tap travels with the device (original framing).** Meta's safety story for Muse rests heavily on approvals: the agent asks before sending email or making a purchase. But an approval is a tap on the screen in front of the user, and Meta documents no PIN, no biometric re-check, no second factor on that tap. If the person holding the phone is twelve, the person approving is twelve. The permission setting Parent Zone flags is "a setting for the adult account holder. It is not a parental control." The distinction matters: a control that assumes the holder is the account owner is not a control at all in a house with children.

**The memory problem for children who never signed up (original connection).** Anything a child tells a parent's Muse is filed into the parent's memory: the editable MEMORY.md file, and, per TIME's October 6, 2026 reporting, the per-person pages the agent keeps on people in the user's life, updated hourly. The child has no account, no delete path, and no way to ask to be forgotten, because the forget skill belongs to the account holder. The child is a data subject in someone else's dossier. This extends the #833 digital-estate finding (the memory file outlives its owner) in the other direction: the memory file also absorbs people who never agreed to be in it, starting with the youngest ones in the house.

**The three-rating contradiction (original observation).** Ask three stores whether Muse is for children and get three answers: Apple says 18+, Google Play says "Teen," the UK Play Store says PEGI 12. The terms of service say 18+. A parent who checks the Play Store sees "Teen" and reasonably concludes the product is fine for a teenager. The label meant to communicate the rule contradicts the rule. Meta restricted the app to 18+ accounts on Play while leaving the Teen rating in place; the contradiction is visible in screenshots from November 2026.

**The Charm test (original framing).** The Muse Charm is the sharpest version of the design question. A wearable shaped like a toy, marketed into the holidays, running the same adult service that Meta's spokesperson says "doesn't block legal adult behavior." Parent Zone's line is the whole story: "A cute character and a toy-like device can make a service feel safe and child-friendly, but it is still the same adult service underneath." The Charm has not shipped yet, so this is a design claim, not an observed harm, but the design is the point: nothing about the Charm's form signals 18+.

## What Meta has NOT said (limitations)

- No documented case of a child misusing a parent's Muse account (spending, messaging, or otherwise). The four access paths are reasoned from how the product works, not observed incidents.
- No public statement from Meta on whether approvals require a PIN or biometric step; the article will say no such step is documented, not that none exists.
- The Muse Charm has not shipped as of November 29, 2026; claims about it concern its announced form and marketing, not observed behavior.
- Play Store ratings vary by region and may change; the Teen/PEGI 12 ratings are as screenshotted in November 2026.
- Meta AI (13+, with supervision) is a different product from Muse (18+); the article must keep them distinct and not imply the supervision tools apply to Muse.
- Character.AI litigation is context, not precedent: no court has found any company liable for chatbot harm to a minor, and the January 2026 settlements admit nothing.

## Strongest counterargument (to state at full strength)

Meta's position is coherent and the article must not pretend otherwise. The product is for adults. The terms say so, the App Store says so, signup enforces it with a date of birth, and Meta goes further than a birthdate: the Play Store blocks under-18 accounts outright and the terms allow card verification. Adults are responsible for their own devices; nobody expects a bank app to include a child mode because a child might pick up a parent's phone. And Meta does offer an AI for teenagers: Meta AI is 13+, with parental supervision added in October 2026, topic visibility, and a Limited Content setting. A parent who wants an AI assistant for their teen already has one, built by the same company, with the controls this article says are missing. On this reading, demanding a kid mode inside an adults-only agent mistakes a boundary for a bug, and the honest advice is the boring kind: lock your phone, don't hand a child a device logged into an agent that can spend money, and use the teen product Meta built for teens. The piece should say that plainly and let the reader weigh it against the four access paths.

## Facts to use in the draft

- Muse launched September 8, 2026 (US); UK launch November 24, 2026. Free tier with usage limit; paid subscriptions reported at $20/month Power, $100/month Maximum.
- 18+ everywhere in the terms: Muse Glimmer usage policy ("not intended for individuals under the age of 18"); App Store 18+; signup requires date of birth, under-18 cannot create an account; Play Store developer restriction for under-18 accounts; terms effective November 17, 2026 allow card verification for age.
- Rating contradiction: Apple 18+, Google Play "Teen" (US), UK Play Store PEGI 12.
- No parental controls in Muse (Parent Zone, Protect Young Eyes). Approval/permissions setting is for the adult account holder.
- Meta AI supervision (October 5, 2026): parents see topics teens asked about in the past 7 days, not conversations; Limited Content setting; does not cover Muse.
- Horizon Worlds Family Center: per-world approval, time limits, Gen AI feature visibility, for children 10-12 with supervised accounts.
- WIRED's Reece Rogers: Muse produced explicit sexual messages from basic prompts. Meta spokesperson Daniel Roberts: "Muse is an app for people 18 and over that allows them to engage in adult conversations, if they choose, using a private and secure VM only accessible to them. Muse is built to help people get things done and it doesn't block legal adult behavior."
- Character.AI: 21.6M US accounts, 2.1M+ declared under 18 (March 2025); 26+ lawsuits since October 2024; Garcia settled in principle January 7, 2026; 39 state AGs filed notice October 14, 2026; ~100 state chatbot bills active (ITIF, August 2026); China restricted companion services for minors July 15, 2026.
- Muse Charm: Tamagotchi-like wearable, expected holiday season 2026.
- Muse inside WhatsApp: connectable once set up in Muse first; a child with access to the family WhatsApp can message it.
- Memory: Muse keeps an editable MEMORY.md file (Assistant > Identity > Memory); per TIME (October 6, 2026), per-person pages update hourly and conversations are analyzed nightly.
