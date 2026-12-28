# Research: Fake Muse apps, real Facebook login
Slug: muse-fake-apps-real-login-2026
Journalist: Elena Vasquez (design and UX of trust signals)
Publish target: Dec 29, 2026 (#863, after Dec 28 cap)

## Kill test
Pass. Helps a reader tell real Muse from an impersonator, understand why 2FA and a genuine login page did not protect people, and run a concrete recovery audit. Not covered in the 80 index articles (checked slug list Dec 28).

## Primary / strong sources
1. Malwarebytes, Dec 21, 2026: five fake Muse-themed apps found by Hussein Saleh, same infrastructure, Apple removed them; names listed; harmless in review, remotely switched to a Facebook login button; real Facebook sign-in inside the app browser window; session captured after 2FA; official publisher Meta Platforms, Inc.; recovery steps (uninstall, sign out all other sessions in Accounts Center, change password, check linked accounts and ad activity, facebook.com/hacked).
   https://www.malwarebytes.com/blog/ai/2026/12/fake-muse-apps-stole-facebook-accounts-even-with-2fa-switched-on
2. The Hacker News via secondary summaries Dec 19, 2026, based on Saleh Dec 17 investigation: bundle IDs for the five, shared backend support-url.fly.dev, remote configuration login kit, hosted phishing service with registration/dashboard, quote from Saleh on review bait-and-switch.
   https://www.allthingsmuse.com/articles/fake-muse-apps-app-store-facebook-sessions
   https://cybersecurityweekly.eu/2026/12/19/fake-meta-muse-apps-hijacked-facebook-accounts/
3. Saleh tracker updates via later reporting Dec 23-27: count is messier than five. One listed app (Muse Ai Prompt Helper: Agent) reportedly impersonated and charged via Apple Pay but showed no Facebook session theft; related Ads Manager impersonators on same backend removed Dec 19; one impersonator (Muse: AI Personal Assistant, com.topmuse.newmuse) still live Dec 23 charging via Apple Pay, no evidence of session theft; 39 fake Meta apps reported since July 2025, 38 removed.
   https://blog.hotbrains.com.br/2026/12/26/fake-muse-apps-iphone-facebook-session-theft/
   https://hard.fyi/live/fake-meta-muse-facebook-accounts-dec-2026/
4. Apple guideline context: guideline 2.5.19 (added Oct 16, 2026, formerly 2.3.1) bars hidden, dormant, or undocumented features and bait-and-switch after review; removal and developer termination are stated penalties. Use as context, attribute carefully.
   https://extensionbooster.net/blog/app-store-guideline-2-5-19-hidden-features/

## Original angle
Trust-signal audit: every signal a careful user checks was genuine except one line. Logo real, login page real, password worked, 2FA worked, App Store ad slot real. Only seller/publisher line and the container (whose browser window) differed. Interfaces teach users to check the page, not the frame. Count dispute (five headline vs tracker nuance) shows removal headlines overstate closure: a taken session survives app removal, and one impersonator remained live Dec 23.

## Limitations to state
No victim count published. Saleh could not confirm exfiltration destination for part of traffic (encrypted config). Whether Prompt Helper stole sessions is disputed. Still-live status is as of Dec 23 tracker, may have changed. No Apple or Meta statement in sources checked beyond removals.

## Counterargument
Apple did remove the apps within days, 2FA still protects against password reuse, and checking publisher is a known defense. Answer: removal does not revoke stolen sessions, and the defense asks users to read the least salient line on the listing while every salient signal says genuine.
