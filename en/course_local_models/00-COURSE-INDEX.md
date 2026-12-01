# Course: from a model to your own agent — index

> **Purpose of the whole thing.** After working through this course you can **build from scratch
> your own agent in the OpenClaw / Claude Code class** — a loop that reads files, writes code,
> runs commands, sees images, listens and speaks, remembers context and **works offline on your
> own hardware** — and you understand every layer underneath it.
>
> Not "you can use a framework". You understand why a framework does what it does, and you can
> write it yourself. **Only then do you consciously choose off-the-shelf tools.**

---

## The path

```
  PART 1 ──► you talk to the model, you understand the stack
     │        tokens/weights/runtime/server, llama-cli, llama-server, curl
     ▼
  PART 2 ──► you FEEL the model
     │        tokenizer, logits, sampling, KV-cache, embeddings
     ▼
  PART 3 ──► you FORCE the model to obey
     │        chat template, GBNF grammars, determinism, evaluation
     ▼
  PART 4 ──► you give the model MEMORY
     │        embeddings, vector database, chunking, citations, compaction
     ▼
  PART 5 ──► you give it SENSES
     │        vision, Whisper (hearing), Piper (speech) — plus a hardware list
     ▼
  PART 6 ──► you build the AGENT LOOP          ◄── this is where "Your OpenClaw" is born
     │        tools, file editing, shell, errors, subagents, journal
     ▼
  PART 7 ──► you lock it in a CAGE
     │        bwrap, limits, network, prompt injection, audit, monitoring
     ▼
  PART 8 ──► you make it FAST
     │        prompt cache, speculative decoding, quantization, LoRA, multi-GPU
     ▼
  PART 9 ──► you get to know the ECOSYSTEM
     │        alternative engines, OCR, databases, frameworks — CUDA, ROCm & Apple Silicon
     ▼
  PART 10 ─► optional: a HYBRID with the Claude API
              routing, privacy boundary, offline-first
```

⚠️ **The order is not decoration.** Part 6 cannot be understood without part 3 (without
grammars a local model will not call a tool reliably). Part 8 cannot be understood without
part 2 (without the KV-cache you do not know what you are optimizing). **Do not skip ahead —
except for part 9, which you can read at any time.**

---

> **Prerequisites & hardware tiers**
>
> - **Skills:** comfort with a terminal (Linux or macOS), basic Python 3, and `curl`. No machine learning background required.
> - **Minimum:** 8–12 GB VRAM (NVIDIA CUDA / AMD ROCm) or 16 GB unified memory (Apple Silicon), or CPU-only with 16+ GB RAM — runs 4B–8B Q4 models smoothly for all core exercises.
> - **Recommended:** 16–24 GB VRAM (or 24–32 GB Apple Silicon) — runs 11B–20B models comfortably with larger context windows and faster agent loops.
> - **Multi-GPU (optional):** 2+ GPUs unlock 32B–80B models, extra headroom for speculative decoding, and the multi-GPU scaling section in Part 8.

---

## Files

| # | File | Level | What you will learn | Time |
| :-- | :-- | :-- | :-- | :-- |
| 1 | [LOCAL-MODELS-FUNDAMENTALS.md](LOCAL-MODELS-FUNDAMENTALS.md) | ⭐ | the local LLM stack, GGUF quantization, downloading models, `llama-cli`, `llama-server`, `llama-swap`, first tools | ~3 h |
| 2 | [02-MODEL-INTERNALS.md](02-MODEL-INTERNALS.md) | ⭐⭐ | tokenizer, logits, **sampling**, **KV-cache**, embeddings, perplexity | ~4 h |
| 3 | [03-CONTROL-AND-RELIABILITY.md](03-CONTROL-AND-RELIABILITY.md) | ⭐⭐⭐ | raw chat template, ⭐ **GBNF grammars**, JSON Schema, determinism, **evaluation harness** | ~5 h |
| 4 | [04-MEMORY-RAG-AND-CONTEXT.md](04-MEMORY-RAG-AND-CONTEXT.md) | ⭐⭐⭐⭐ | embeddings, **vector database from scratch**, chunking, BM25, hybrid, citations, compaction | ~6 h |
| 5 | [05-MULTIMODALITY.md](05-MULTIMODALITY.md) | ⭐⭐⭐⭐ | **vision** (`llama-mtmd`), **Whisper**, **Piper**, voice loop + ⭐ **hardware guide** | ~6 h |
| 6 | [06-AGENT-LOOP-FROM-SCRATCH.md](06-AGENT-LOOP-FROM-SCRATCH.md) | ⭐⭐⭐⭐ | ⭐⭐ **agent loop**, tool protocol, `read`/`edit`/`bash`, guard, subagents, journal | ~8 h |
| 7 | [07-SANDBOX-SECURITY-MONITORING.md](07-SANDBOX-SECURITY-MONITORING.md) | ⭐⭐⭐⭐ | `bwrap`, `systemd-run`, network control, ⭐ **prompt injection**, audit, monitoring | ~5 h |
| 8 | [08-OPTIMIZATION-OFFLINE.md](08-OPTIMIZATION-OFFLINE.md) | ⭐⭐⭐⭐⭐ | prompt cache, ⭐ **speculative decoding**, routing, custom quantization, LoRA, multi-GPU scaling | ~7 h |
| 9 | [09-TOOL-LANDSCAPE.md](09-TOOL-LANDSCAPE.md) | ⭐⭐⭐ | ⭐ **tool catalogue** (CUDA, ROCm & Apple Silicon compatibility): engines, OCR, databases, frameworks, evaluation | ~3 h |
| 10 | [10-HYBRID-LOCAL-PLUS-CLAUDE.md](10-HYBRID-LOCAL-PLUS-CLAUDE.md) | ⭐⭐⭐ | privacy boundary, hybrid router, costs, **offline-first** | ~3 h |

**Total: ~50 hours of hands-on-keyboard work.** This is not a course to be read.

---

## Conventions in all files

Load the course environment variables once per terminal session so every command can find your `llama.cpp` binaries (`$LB`) and models (`$M`):

```bash
cd ~/llm-education   # repository directory (yours may differ)
source rig-env.sh
```

Edit `rig-env.sh` in the repo root (variables at the top): the paths to your models (`$M`, `$BIELIK`, …),
to `llama.cpp` (`$LB`), and optionally which GPUs to expose (`CUDA_VISIBLE_DEVICES` on NVIDIA or
`HIP_VISIBLE_DEVICES` on AMD ROCm). Each variable can also be set in your shell before `source rig-env.sh` —
the script only fills in defaults. Then verify:

```bash
source $LLMEDU/rig-env.sh
$LB/llama-cli --version    # prints your llama.cpp version and build number
```

### Reference models used in examples

| Shorthand | Typical size | Role in the course |
| :-- | --: | :-- |
| `$BIELIK` | ~11.9 GB | Polish-capable Q8 model — Polish-language exercises |
| `$OSS20` | ~12.1 GB | ⭐ **main agent model** — fast general reasoning & tools |
| `$QWEN32` | ~19.8 GB | stronger dense model — the large tier in the router |
| `$QWEN80` | ~49.7 GB | MoE model — experiments with `-cmoe` and multi-GPU / RAM offload |
| `$DRAFT` | ~850 MB | ⭐ **draft model** — speculative decoding (part 8) |

> **Using lighter models on 8–16 GB VRAM or Apple Silicon:** `$BIELIK` is used specifically for
> Polish-language exercises, and none of the model choices above are mandatory. **Any 7B–14B Instruct
> GGUF** (for example `Qwen2.5-7B-Instruct` or `Llama-3.1-8B-Instruct` in `Q4_K_M`, ~4.5–5 GB) works
> as a drop-in replacement — simply point the variables in `rig-env.sh` to your downloaded `.gguf` files.

---

## Course principles

1. **No frameworks until you have written it yourself.** You will meet frameworks in part 9
   and you will know what they hide.
2. **Pure Python, no `numpy` and no `torch`.** A dot product written as a loop teaches
   more than `np.dot()`. Where an external library is needed, it is stated explicitly.
3. **Every command has an explanation of what it does and what output to expect.**
4. **Every chapter ends with an exercise that actually produces something.**
5. **Do not optimize without measuring.** Every lever in part 8 has a number before and after.
6. **Pitfalls (`P…`) share one numbering.** P1–P18 cover general GPU/hardware setup pitfalls (the ones
   that matter are explained where they occur). **Software pitfalls covered in this course: P20–P52.**

---

## Register of software pitfalls

| ID | Pitfall | Part |
| :-- | :-- | :-- |
| P20 | Counting tokens with another model's tokenizer | 2 |
| P21 | `repeat_penalty > 1.0` breaks JSON generation | 2 |
| P22 | Context is VRAM: weights + KV-cache together | 2 |
| P23 | Context overflow can be **silent** | 2 |
| P24 | A generative model used as an embedding model — weak | 2 |
| P25 | Not every model has a `system` role | 3 |
| P26 | A grammar with no exit loops the generation | 3 |
| P27 | A grammar costs 10–30% tok/s | 3 |
| P28 | One sampling profile for the whole agent | 3 |
| P29 | A chunk without metadata — poorly retrieved | 4 |
| P30 | Vectors are useless for identifiers | 4 |
| P31 | Compaction loses exact numbers | 4 |
| P32 | Integrated GPU (iGPU) picked up by ROCm — models land on small VRAM | 5 |
| P33 | `mmproj` incompatible with the model | 5 |
| P34 | OuteTTS speaks Polish poorly | 5 |
| P35 | TTS without number normalization | 5 |
| P36 | Whisper hallucinates on silence and noise | 5 |
| P37 | The model forgets to call `odpowiedz` | 6 |
| P38 | No freshness check — the agent eats the human's changes | 6 |
| P39 | A command allowlist is **not** a sandbox | 6 |
| P40 | A single observation fills the whole context window | 6 |
| P41 | Delegation has a fixed cost | 6 |
| P42 | `--bind` instead of `--ro-bind` on a system directory | 7 |
| P43 | Mounting the home directory ends the sandbox | 7 |
| P44 | No `--new-session` — injection into the terminal | 7 |
| P45 | `HTTP_PROXY` is a convention, not enforcement | 7 |
| P46 | A changing system prompt kills the prompt cache | 8 |
| P47 | The draft model eats VRAM and may slow things down | 8 |
| P48 | Routing between servers invalidates the cache | 8 |
| P49 | PPL on calibration text is artificially good | 8 |
| P50 | `-np` splits the context, it does not multiply throughput | 8 |
| P51 | A regex filter lets through what you did not anticipate | 10 |
| P52 | Silent dependence on the cloud | 10 |

---

## Where things live

| File | Role |
| :-- | :-- |
| **course `00`–`10`** | **how it works and how to build an agent on it** |
| `rig-env.sh` (repo root) | paths to models and binaries, optional GPU selection |

**Directories that will appear during the course:**

```
$KURS/       measurement tools, RAG, evaluation sets
$AGENT/      ⭐ your agent loop, sandbox, audit, journals
$NARZEDZIA/whisper.cpp/  STT (part 5)
$NARZEDZIA/piper/      TTS (part 5)
~/models/     models: embed/, vl/, tts/, wlasne/
```

---

## Before you start — check the workstation

```bash
# 1. Check your GPU / unified memory (run the one matching your hardware):
nvidia-smi                                                  # NVIDIA (CUDA)
rocm-smi --showid                                           # AMD (ROCm)
system_profiler SPDisplaysDataType | grep -E "Chipset|VRAM|Metal"  # Apple Silicon (macOS)

# 2. Check llama.cpp binaries (installed in Part 1 if you do not have them yet):
source $LLMEDU/rig-env.sh && $LB/llama-cli --version

# 3. Check downloaded GGUF models (at least one 7B+ Instruct model to start):
find ~/models -name '*.gguf' 2>/dev/null

# 4. Check free disk space (plan for 20–50+ GB depending on how many models you download):
df -h ~ | tail -1
```

> **AMD ROCm note (Pitfall P12/P32) — integrated GPU (iGPU) exposed as a ROCm device.**
> On desktop systems with an integrated GPU alongside discrete AMD cards, `rocm-smi` may list
> the iGPU (often with only 512 MB–2 GB VRAM) as an extra ROCm device. Small models can
> land there and run 50× slower. Set `HIP_VISIBLE_DEVICES` in `rig-env.sh` (for example
> `HIP_VISIBLE_DEVICES=0` or `0,1` after inspecting `rocm-smi --showid` / `amd-smi list`) so
> `llama.cpp` uses only your discrete GPU(s). If you add or move GPUs later, re-check the
> device indices and update `rig-env.sh`.

---

**Start: [LOCAL-MODELS-FUNDAMENTALS.md](LOCAL-MODELS-FUNDAMENTALS.md).**

---

## After this course: course 2

**[`../course_agentic_apps/00-INDEX.md`](../course_agentic_apps/00-INDEX.md)** — ⭐ **agentic applications on local models.**
Nineteen parts, ~102 h. Course 1 teaches **how a model works**. Course 2 teaches
**how to build a system around it that can be trusted**:

```
a harness across many context windows · bi-temporal memory · code-mode
production sandbox · proactivity · a fleet of three agents
evaluation and traces · OWASP ASI01–ASI10 · releases and runbook
```

It builds **one growing system** `$OSA/` with three personal agents.
Every part has an **experiment with an empty table for your measurement**. Pitfalls **P60–P139**.

⚠️ **Do not start course 2 before part 6 of course 1** — the whole of course 2 stands on the
agent loop you build there.
