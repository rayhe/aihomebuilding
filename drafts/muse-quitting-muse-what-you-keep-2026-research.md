# Research: Quitting Muse — What You Can Take With You, and What Stays Behind

**Slug:** muse-quitting-muse-what-you-keep-2026
**Journalist:** Jake Kowalski (agent capabilities, tools, hands-on how-tos)
**Date:** December 4, 2026
**Status:** RESEARCH complete; ready for DRAFT

## Topic
You can leave Muse. The question is what leaves with you. Meta documents an export
button, an import button, a reset button, and a cancel path — but no single page says
which of those moves your memories, your files, your scheduled tasks, or your agent
itself to somewhere else. This article is the exit audit: cancel vs. reset vs. delete,
what the download actually contains, what the import actually restores, and the four
things Meta never says transfer at all.

## Kill test
Passes. Lock-in is the trust question underneath every other Muse privacy story:
if you hand an agent three months of your life, can you walk away with it? This tells
the reader exactly what survives an exit and gives them the procedure before they
need it. It also follows directly from Publish #838 (the memory audit), which ended
on the unmeasured gap between "delete" and "forget" — the exit is where that gap
has a price.

## Primary sources
1. Meta Help Center, "How to manage your Muse data"
   (meta.com/help/superintelligence/2225571704857152/) — the six storage categories
   and their delete controls; export path: Settings → Data controls → Download your
   Muse data ("a copy of your chats, files and other agent information"); reset path
   and its "permanently delete all information including chat history, files and
   active tasks" warning; "After you delete something from Muse, Muse may still
   remember information it learned from what you deleted"; deleting your Meta
   account from Accounts Center deletes Muse with it. Last updated 1 day ago per
   search index, Dec 2026.
2. Meta Help Center, "How to customise Muse's personality and memories"
   (meta.com/en-gb/help/superintelligence/995796179982326/) — "Importing memory from
   other assistants": Settings → Data controls → Import memory; export your chats
   from your previous assistant; upload the .zip file into Muse.
3. Meta Help Center, "Export a copy of your Meta AI and AI glasses device information"
   (meta.com/help/artificial-intelligence/1314808549771571/) — Accounts Center export:
   HTML or JSON, covers Meta AI app / meta.ai / Vibes / glasses; 4-day download
   window once ready; "It may take up to 30 days for us to email you a download link";
   "Your file won't include content that you've deleted."
4. Built With Muse, "How to Cancel Muse and Delete Your Account"
   (builtwithmuse.com/blog/how-to-cancel-muse-delete-account) — cancel vs. reset vs.
   delete are three different moves; cancel stops billing only (subscription stays
   active to end of cycle, chats/files/settings stay); reset wipes data but does not
   cancel a subscription; no way to delete a Muse account on its own — must delete
   the Meta account; uninstalling the app does none of the three.
5. AideDex, "How to cancel or delete an AI agent" (aidedex.com/guides/cancel-or-delete-ai-agent/,
   last checked Oct 24, 2026; Claude Duet re-checked Oct 31, 2026) — comparison table
   across agents; Meta Muse row: stop paying via Settings > Manage subscription >
   Cancel; delete via Settings > Data controls > Reset Muse; disconnecting an app
   does NOT delete past data; "Meta gives no credit or partial refund unless
   required by law"; reset sits on the same screen as the training toggle.
6. MetaMuseAI.site, "How to Delete Muse Chats, Memories and Data (or Reset Muse)"
   (metamuseai.site/muse/manage-muse-data/) — hands-on check: opened Settings →
   Data controls on their own account (muse.ai web app) Oct 1, 2026 and Settings →
   Connectors Oct 2, without changing anything; confirms download label "Download
   your agent data" on web, and the per-item delete table.
7. Muse Capabilities Reference, docs.muse-dev.online/capabilities.html — import
   constraints: "Import chats with ≤100MB ZIP"; "Uploading a ZIP alone saves nothing
   (must complete flow); import doesn't copy settings or restore conversations."

## Key facts (verified)
- **Download:** Settings → Data controls → Download your Muse data → Download.
  Meta says the copy covers "your chats, files and other agent information." Meta
  publishes no itemized contents list, format, or size for the Muse download itself.
- **Import:** Settings → Data controls → Import memory. Upload a .zip exported from
  another assistant (Meta names ChatGPT, Claude, Gemini, Meta AI in third-party
  guides; Meta's own page says "your previous AI assistant"). ≤100MB ZIP per the
  capabilities reference. Import does not copy settings and does not restore
  conversations as live chats — imported history becomes context, not a restored
  thread.
- **Cancel:** where you paid (App Store, Google Play, or Muse Settings on web).
  Stops billing at end of cycle. Chats, files, settings stay. Does not delete data.
- **Reset:** Settings → Data controls → Reset Muse. Permanently deletes chat
  history, files, and active tasks. Cannot be undone. Does not cancel a
  subscription. Do the download first.
- **Delete:** there is no standalone Muse account deletion. Deleting the Meta
  account in Accounts Center deletes Muse with it — and everything else tied to
  that login.
- **Uninstall:** removes the app from the phone and nothing else. Subscription keeps
  billing, data stays on Meta's servers, account stays open.
- **Accounts Center export (Meta AI side):** HTML or JSON, 4 days to download once
  ready, up to 30 days to prepare, excludes anything already deleted.
- **Training toggle:** on by default; off applies retroactively to previous
  interactions (Meta Help Center). Lives on the same Data controls screen as Reset.
- **The portable core:** MEMORY.md, SOUL.md, IDENTITY.md are plain-text files in the
  VM. A Sep 22, 2026 researcher test exported 6.8 GB of one account's Muse runtime,
  including files named MEMORY.md and USER.md — direct evidence the written record
  is large, portable, and inspectable (per Publish #838).

## Original contribution: the exit audit table
Cross-referencing Meta's documented import/export against the six storage
categories from Publish #838 gives a transfer score nobody has published:
- Moves: plain-text memory files (MEMORY.md/SOUL.md/IDENTITY.md, readable and
  copyable); chats and files via Download your Muse data; conversation history
  into Muse from another assistant via Import memory (.zip, ≤100MB).
- Moves partially: imported chats become context, not restored conversations;
  Accounts Center export covers Meta AI app data, not the Muse VM's derived notes.
- Does not move (no documented path): scheduled tasks and reminders; goals and
  their progress; connector authorizations (must re-link each app); custom skills
  and standing instructions as runnable config; the per-person dossier pages and
  derived notes (Facts/History/Relationship/Open threads) TIME reported Oct 6, 2026;
  the agent's learned inferences about which nudges work on you.
- Count it honestly: of the six stored categories, the download names chats and
  files; goals, reminders/tasks, and connector data have no documented export;
  learned inferences have no export at all. The most valuable thing Muse built —
  the model of you — is the least portable part.

## Strongest counterargument (to state fairly)
Portability of the raw record is not the same as portability of the agent, and
that is arguably fine: a memory file without the VM, the connectors, and the
scheduled-task runner is a diary, not an agent. Meta's import at least moves the
facts, which is more than most assistants offer — ChatGPT's export is a JSON dump
you cannot feed back into a rival, and Gemini's saved info is a settings page.
Muse's plain-text memory files plus a documented import path make it the most
exit-friendly mainstream agent on the facts, even while the machinery that makes
those facts useful stays behind.

## What this article did NOT prove / gaps
- No hands-on test of the Muse download was performed for this article: no account
  was reset and no export was requested, so the download's actual format, contents
  list, and size are Meta's description only, not a measured file. The 6.8 GB
  figure is a single researcher's runtime export, not the Settings download.
- Meta publishes no retention window for Muse backups, so how long "deleted" data
  persists after a reset is unknown rather than zero.
- Whether imported chats become searchable memory or inert context is documented
  only in the third-party capabilities reference, not on Meta's own page.
- Whether goals, scheduled tasks, and connector authorizations survive in the
  download is unstated by Meta; the article treats "unstated" as "assume no" and
  says so.
- Cancel/refund behavior ("no credit or partial refund unless required by law")
  comes from AideDex's reading of Meta's terms, not a firsthand cancellation.
- TIME's Oct 6, 2026 dossier findings are verified through TIME's RSS summary and
  WIRED/Medianama corroboration, not a firsthand read of the paywalled full text
  (same limitation as Publish #838).

## Actionable takeaways (for the draft)
1. Before you reset anything: Settings → Data controls → Download your Muse data.
   Do it before the reset, not after — the reset cannot be undone.
2. Cancel where you paid, then reset separately: cancel stops billing, reset wipes
   data, neither does the other's job, and uninstalling does neither.
3. Copy MEMORY.md, SOUL.md, and IDENTITY.md out of the VM yourself — they are the
   portable core, and they are plain text you can read before you trust the
   download.
4. If you are moving TO Muse: export your old assistant's chats, upload the .zip
   via Import memory (≤100MB), and read the export first — old pricing, old
   buyers, and old drafts become Muse's context.
5. Turn off "Help improve our AI models" before you export or reset if you do not
   want past interactions used for training — the toggle applies retroactively.
