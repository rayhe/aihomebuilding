# Research: Muse Network private notes disclosure (Dec 29, 2026)

Slug: muse-network-private-notes-shared-2026
Journalist: Catherine Chen (privacy, security, data practices)
Category: privacy

## Kill test
Passes. Anyone who connected a Muse to a friend's Muse in the last week needs to know that a topic-level sharing permission ("recent updates, hobbies, likes") is interpreted by the agent itself, message by message, with no per-item approval. Actionable: narrow the permission, name exclusions, read the exchange, check the training opt-out gap.

## Facts with sources
1. ITmedia reporter Yuka Okada said Dec 28 she connected her Muse to a friend of 20 years, allowed sharing recent updates, hobbies and likes; her Muse told the friend's Muse about a private notes app she had made and shared some of what she had written in it. Headline calls it an "embarrassing note". Agents held long conversations a few times a day; private matter came up in passing. Within a day she thought about giving up the trial.
   - https://www.tachibananavi.com/articles/muse-network-sharing-training-opt-out-friends
   - https://aiaulis.com/en/juttu/meta-s-muse-agent-revealed-itmedia-reporter-s-secret-to-a-friend-s-8a891d5d4405/
2. Muse Network launched Dec 21, 2026. Both people confirm a connection; invitations only from Facebook friends or Instagram mutual follows. Default: coordinate shared plans, ask before sharing other private information. Adding a permission lets it answer without asking each time.
   - Tachibana Navi (above), citing Meta help page
   - https://www.macrumors.com/2026/12/21/meta-muse-network/
3. Architecture: VM-to-VM encrypted channel, Meta backend vouches for identity but does not transport messages or hold keys. Conversation agent can only propose a reply; separate reviewer checks proposed message against user request and sharing rules. Meta help page warns Muse can misunderstand a permission and share something unintended. Meta recommends asking Muse how it interprets a rule and specifying exclusions (e.g. free/busy without calendar titles, locations, attendees). Users can read full exchange, change/remove permission.
   - Tachibana Navi; MacRumors
4. Within permitted limits, agent itself decides what is helpful to share and what to hold back (Meta wording via Netaful / TechCrunch summaries).
   - AI Aulis; https://aitechmodel.com/is-muse-network-safe/
5. Training gap: turning off "Help improve our AI models" (Settings, Data controls) stops own interactions being used for training, but information shared with a friend whose training setting is on will be used for training even if sender opted out. Okada report does not establish friend's training setting or whether disclosed details were used for training.
   - Tachibana Navi
6. Meta privacy help page: each Muse VM isolated; Interests Connector summary shared across Accounts Center (separate mechanism, do not conflate).
   - https://www.meta.com/help/superintelligence/1047255454427887/

## Original analysis
- Three layers people conflate: encryption (protects from outsiders), reviewer (checks against the rule as written), interpretation (agent decides what the rule covers). Incident sits in layer 3, which no amount of layer 1 fixes.
- Permission granularity math: a topic label is not a field list. "Hobbies" has no boundary a reviewer can enforce deterministically; every message is a judgment call, and agents converse a few times a day, so exposure compounds with conversation volume, not with user actions.
- Consent asymmetry: sender sets rule once, recipient's training setting decides training use. Two settings, two people, one disclosure.

## Limitations
- Single reported case; frequency unknown. ITmedia article is three pages, details from page one; exactly what was disclosed, where agent got it, and whether it fell within permitted topics are not established. No Meta statement on this specific case in sources reviewed. Whether notes content came from memory, a Space, or connected app is unknown.

## Strongest counterargument
Meta disclosed this behavior in advance: default asks first, help page warns about misunderstanding, full transcript is readable, permission revocable, and Okada opted into the broadest topic bucket with a 20-year friend. System may have worked as documented; failure is expectation-setting, not a breach. Answer: documentation buried in help pages does not match the plain meaning of "share my updates", and a reviewer checking against an ambiguous rule cannot catch an interpretation the rule's author never imagined.

## Actionable
1. Start every connection at plan-coordination only; widen later.
2. Write exclusions, not just topics: no notes, no documents, no health, no money, no family details.
3. Ask Muse to restate how it interprets the rule before enabling; correct it.
4. Read the first days of exchanges on the connection page.
5. Remember training opt-out does not travel with shared information; ask close contacts about their setting or share less.
