#!/bin/bash

# Qwen 3.5 9B (Unsloth UD-Q6_K_XL) – llama.cpp server
# Sampler profile: non-thinking, agentic coding (Qwen/Unsloth recommended values)

./llama.cpp/build/bin/llama-server \
  --model llms/Qwen3.5-9B-UD-Q6_K_XL.gguf \
  --alias qwen9b \
  --host 0.0.0.0 \
  --port 11434 \
  --n-gpu-layers 99 \
  --threads 4 \
  --ctx-size 32768 \
  --cache-type-k q8_0 \
  --cache-type-v q8_0 \
  --flash-attn on \
  --parallel 1 \
  --temp 0.6 \
  --top-p 0.95 \
  --top-k 20 \
  --min-p 0.0 \
  --presence-penalty 0.0 \
  --repeat-penalty 1.0 \
  --jinja
