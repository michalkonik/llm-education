# rig-env.sh — shared environment template for the courses (EN / PL).
# Usage (from repository root):
#     source rig-env.sh
# or from any directory:
#     source <path-to-llm-education>/rig-env.sh
#
# TEMPLATE: override any variable in your shell BEFORE sourcing, e.g.:
#     M=/data/models LB=/opt/homebrew/bin source rig-env.sh
# or edit the defaults below to match your local setup.

# --- Repository and working directories -------------------------------
# Everything created by the courses (scripts, databases, evals, Python venvs, tools)
# lives INSIDE the repository in git-ignored folders.
export LLMEDU="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
case "$LLMEDU" in *" "*) echo "⚠️  Repository path contains a space — some course commands may fail: $LLMEDU" ;; esac
export KURS=$LLMEDU/pl/kurs_lokalne_modele/praca                 # Course 1: scripts, DBs, evals, grammars
export AGENT=$KURS/agent                                         # Course 1, Part 6+: agent built from scratch
export OSA=$LLMEDU/pl/kurs_aplikacje_agentowe/praca/os-agenta    # Course 2: agent OS system
export VENVS=$LLMEDU/.venvs                                      # Course Python venvs (hf, kurs, dok, ...)
export NARZEDZIA=$LLMEDU/narzedzia                               # Tools built during courses (whisper.cpp, piper)
mkdir -p "$KURS" "$(dirname "$OSA")" "$VENVS" "$NARZEDZIA"

# --- Binaries ---------------------------------------------------------
# Point $LB to the folder containing llama-cli and llama-server
# (e.g. ~/llama.cpp/build/bin on Linux, or /opt/homebrew/bin on Apple Silicon).
export LB=${LB:-~/llama.cpp/build/bin}
export WB=${WB:-$NARZEDZIA/whisper.cpp/build/bin}                # Built in Course 1 Part 5

# --- Models -----------------------------------------------------------
# Shared local models directory. Swap any path below for a smaller GGUF
# (e.g. a 7B-8B Q4_K_M Instruct model on 8-16 GB VRAM / Apple Silicon).
export M=${M:-~/models}
export BIELIK=${BIELIK:-$M/bielik-11b/Bielik-11B-v3.0-Instruct.Q8_0.gguf}
export OSS20=${OSS20:-$M/gpt-oss-20b/gpt-oss-20b-MXFP4.gguf}
export QWEN32=${QWEN32:-$M/qwen3-32b/Qwen_Qwen3-32B-Q4_K_M.gguf}
export QWEN80=${QWEN80:-$M/qwen3-next-80b/Q4_1/Qwen3-Next-80B-A3B-Instruct-Q4_1-00001-of-00002.gguf}
export DRAFT=${DRAFT:-$M/gpt-oss-120b/eagle3-gpt-oss-120b-Q8_0.gguf}

# Downloaded/added during Course 1 Parts 4-5:
export EMB=${EMB:-$M/embed/bge-m3-f16.gguf}                                      # Part 4
export VL=${VL:-$M/vl/Qwen2.5-VL-7B-Instruct-Q4_K_M.gguf}                        # Part 5
export VLMM=${VLMM:-$M/vl/mmproj-Qwen2.5-VL-7B-Instruct-f16.gguf}                # Part 5
export WMODEL=${WMODEL:-$NARZEDZIA/whisper.cpp/models/ggml-large-v3-turbo.bin}   # Part 5

# --- Optional GPU selection (uncomment only if needed) ----------------
# Single GPU or Apple Silicon (Metal): no extra variables required.
#
# NVIDIA (CUDA) — select specific cards:
#   export CUDA_VISIBLE_DEVICES=${CUDA_VISIBLE_DEVICES:-0}
#
# AMD (ROCm) — exclude an integrated GPU (iGPU) or select specific discrete cards
# (inspect card indices with `amd-smi list` or `rocm-smi --showid`):
#   export HIP_VISIBLE_DEVICES=${HIP_VISIBLE_DEVICES:-0}
#
# AMD ROCm multi-GPU only — disable P2P if your platform hits ROCm P2P hangs:
#   export NCCL_P2P_DISABLE=1
#   export NCCL_PROTO=Simple

# --- Quick verification -----------------------------------------------
# echo "$LLMEDU" "$KURS"      -> repository and workspace directories
# "$LB/llama-cli" --version   -> llama.cpp binary check
# nvidia-smi / amd-smi list   -> visible GPUs
