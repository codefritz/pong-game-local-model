#!/usr/bin/env zsh
# Serve Qwen3-Coder-30B-A3B with llama.cpp (Anthropic-compatible API on :9931).
# Stop with:  pkill -f llama-server
# 131072 ctx + q8_0 KV cache is an estimate of ~7 GB on top of the 17 GB model.
# Lower CTX (e.g. CTX=65536) if memory gets tight.
CTX="${CTX:-131072}"

exec caffeinate -i llama-server \
  -hf unsloth/Qwen3-Coder-30B-A3B-Instruct-GGUF:Q4_K_M \
  --alias qwen3-coder \
  --jinja -fa on \
  -c "$CTX" -np 1 \
  -ctk q8_0 -ctv q8_0 \
  --host 127.0.0.1 --port 9931 \
  "$@"
