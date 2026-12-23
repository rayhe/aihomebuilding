# Research: Muse Glimmer 1.5 local agent model (2026-12-23)

Journalist: Jake Kowalski (capabilities, hands-on how-tos)
Slug: muse-glimmer-15-local-agent-32gb-2026
Kill test: passes. Helps readers decide whether a local open-weights Muse-family model is worth running, what hardware it needs, and how it differs from the hosted Muse personal agent.

## Primary sources
1. Meta Research blog, Dec 18, 2026: https://research.meta.ai/blog/muse-glimmer-1-5
   - 30B dense multimodal, same architecture as Glimmer 1.0, image+video input, reasoning low to xhigh.
   - INT4 ~22.1 GiB weights + 1M KV cache, 2.0% degradation; NVFP4 ~21.8 GiB, 1.3%; excludes 2.5-3.5 GiB runtime buffers. 32 GB RAM enough for 1M context; 24 GiB GPUs fit 512K or 1M with vision encoder CPU offload.
   - Vendor benchmarks (xhigh vs Glimmer 1.0 high): DeepSWE 74.1 vs 4.4, Terminal-Bench 4.1-AA 34.9 vs 0.5, AutomationBench-AA 65.0 vs 6.8, OSWorld v2.1 32.1 vs 1.9.
   - Apache 2.0, dev.meta.ai + Hugging Face, muse-inference open source (uv pip install muse-inference; pull glimmer_1_5; serve), llama.cpp/ExecuTorch/vLLM/SGLang/TorchTitan.
2. Artificial Analysis, Dec 18, 2026: https://artificialanalysis.ai/articles/meta-muse-glimmer-1-5
   - Independent: Intelligence Index v5.1 score 31, best open weights under 40B, +7 over Qwen4 35B A3B (24); ahead of MiMo-V2.6-Pro 27 (1.02T) and Mistral Large 4 24 (1.05T), 4 behind Amazon Ergo 35 (1.1T).
   - Terminal-Bench 4.1 34.8% vs 0.5%, FrontierCode-AA 2.0 26.2% vs 1.3%, AA-Briefcase 487 to 1545 Elo.
   - Knowledge weakness: AA-Omniscience accuracy 28% to 21%, declines 51% of questions (was 5%), hallucination 84% to 34%.
   - No Meta API serving at launch.
3. Hugging Face model card: https://huggingface.co/meta-models/Muse-Glimmer-1.5-30B
   - ~29.6B params incl ~1.8B perception encoder, 52 layers, 1M+ context, knowledge cutoff 2026-02-28, Apache 2.0, BF16 + INT4/NVFP4 + DFlash-2 drafters, safeguards can be removed by fine-tuning, human confirmation recommended for irreversible actions.
4. Version-mismatch check: https://modelbrief.app/muse-glimmer-1-5/articles/benchmarks/
   - Meta cites AA Index v5.0.2 score 34; AA live v5.1 is 31. Do not mix versions.

## Original analysis
- Memory budget: INT4 22.1 GiB + 2.5-3.5 GiB buffers = 24.6-25.6 GiB before OS/apps. On a 32 GB machine that leaves roughly 6-7 GiB of headroom at full 1M context. On a 24 GiB card it does not fit at 1M, hence Meta's 512K / CPU-offload caveat. "Fits in 32 GB" is true and tight.
- Brain without hands: Glimmer is a model, not the Muse personal agent. Local run gives no Gmail, calendar, browser, memory, scheduling, or approvals unless you build/connect a harness. Privacy/offline win is real; product parity is not.
- Knowledge trade: accuracy down, refusal to answer up 10x, hallucination down. Good agent trait, bad encyclopedia trait. Pair with search/tools for facts.

## Limitations / counterargument
- No local hands-on run in this piece; speed/memory figures are Meta's, AA has no speed/cost data.
- Generational benchmark comparisons use xhigh (1.5) vs high (1.0).
- Strongest counter: hosted Muse already does the whole job with connectors and approvals; a local model shifts ops, security, and harness work onto you, and open weights mean safeguards are removable.
