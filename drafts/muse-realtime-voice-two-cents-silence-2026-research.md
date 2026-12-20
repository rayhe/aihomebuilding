# Research: Muse Realtime Voice API (Jake Kowalski)

Kill test: helps builders and small operators decide whether to put Muse's voice in their own product, what it costs, and where it breaks. Pass.

## Primary sources
1. Meta AI Research, "Introducing Muse Realtime Voice," Dec 17, 2026. https://research.meta.ai/blog/muse-realtime-voice
   - Speech-to-speech model powering voice in Muse, now on Meta Model API, plus LiveKit and Pipecat.
   - Asynchronous delegation: voice keeps talking while a Muse text model or your own agent works.
   - Artificial Analysis Speech-to-Speech Index 87 at $1.41/hr of input audio (question audio only, Dec 16 leaderboard), Ember 1.0 Max backend, private evaluation. $1.20 voice + $0.21 tokens.
   - 70+ languages trained, 11 extensively verified. Millions of conversations already in Muse. Responses in a few hundred milliseconds (Meta claim).
2. Meta Model API docs, "Speech to speech with Muse Realtime Voice," dev.meta.ai, read Dec 20, 2026. https://dev.meta.ai/docs/muse-realtime-voice
   - $0.02/min session time, metered per second, handshake to socket close, silence included.
   - Delegation billed separately: backend tokens at model rates, web search per query.
   - Delegation OFF by default; without it model can invent live info (weather example in docs).
   - 60-minute session cap, no resume token; preseeded_history up to 8,192 tokens to continue.
   - Idle: client sending nothing for about 2 minutes drops connection. Keep sending audio incl. silence.
   - No WebRTC or SIP direct; WebSocket only. Browser/mobile needs server relay or LiveKit/Pipecat. Key in handshake, never in app/web page.
   - 200+ voices, default jade, voice fixed per session. 11 languages listed.
   - Voice model calls no function tools itself; delegates to your agent or a Muse model.
   - Audio 24 kHz PCM, real-time pacing enforced.
3. LiveKit, "Add Muse Realtime Voice from Meta to the voice agent you already run," Dec 17, 2026. https://livekit.com (blog)
   - One-line model string meta/muse-realtime-voice-1.0 in AgentSession via LiveKit Inference, no separate Meta key needed there; own-key plugin also exists.
   - Demo: answers patio question while lookup runs, returns with 7:30 table between turns, books it.
   - Turn detection, barge-in stops reply.
4. Meta Model API cookbook recipe, "Build voice agents with LiveKit and Pipecat," dev.meta.ai.
   - Python, ~20 min, Ember 1.1 backend for server-side delegation, client-side delegation to own agent.
   - Architecture: browser/app WebRTC to your agent server, WebSocket to Muse Realtime Voice.

## Math
- 3 min call: $0.06 voice. 10 min: $0.20. 60 min cap: $1.20.
- 1,000 calls x 4 min avg: 4,000 min = $80 voice, before delegation tokens/search/framework/telephony.
- Idle leak: a session left connected 30 min past hangup bills $0.60; 100 such leaks = $60. Close on disconnect is a billing feature.
- Benchmark $1.41/hr is input-audio benchmark accounting, not a production bill.

## Caveats
- No hands-on test in this piece; latency and quality are Meta/benchmark claims.
- Turn-based: replies after user finishes; LiveKit listing notes speech-only replies, interruptions always on (secondary reporting).
- Phone calls need a bridge/framework; no direct SIP.
- Delegation rate depends on backend choice and tool use; Meta does not publish a per-call total.
