#!/usr/bin/env zsh
# Serve Qwen3-Coder-30B-A3B with llama.cpp (Anthropic-compatible API on :9931).
# Tuned for a single user on an M3 Pro (6P+6E cores, 36 GB unified memory).
# Stop with:  pkill -f llama-server
# Memory: ~17 GB model + ~6.5 GB KV (131072 ctx, q8_0) ≈ 24 GB, under Metal's ~27 GB wired limit.
# Lower CTX (e.g. CTX=65536) if memory gets tight.
CTX="${CTX:-131072}"

# -ngl 99      all layers on the GPU (Metal)
# -t 6         only the 6 performance cores; E-cores slow down generation
# -b 2048      logical batch; -ub 512 (default) keeps Metal compute buffers small (memory is tight)
# --cache-reuse reuse the KV cache for shifted prompt prefixes between requests
# sampling     Qwen's recommended settings for Qwen3-Coder
exec caffeinate -i llama-server \
  -hf unsloth/Qwen3-Coder-30B-A3B-Instruct-GGUF:Q4_K_M \
  --alias qwen3-coder \
  --jinja -fa on \
  -ngl 99 -t 6 \
  -c "$CTX" -np 1 \
  -b 2048 -ub 512 \
  --cache-reuse 256 \
  -ctk q8_0 -ctv q8_0 \
  --temp 0.7 --top-p 0.8 --top-k 20 --repeat-penalty 1.05 \
  --host 127.0.0.1 --port 9931 \
  "$@"
