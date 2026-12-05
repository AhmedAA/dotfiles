#!/bin/bash

# Execute native backend server with Ternary Bonsai 2.5 27B (Thinking Mode)
./llama.cpp/build/bin/llama-server \
  --model llms/Ternary-Bonsai-2.5-27B-Q2_0.gguf \
  --alias bonsai-27b \
  --host 0.0.0.0 \
  --port 11434 \
  --n-gpu-layers 99 \
  --threads 4 \
  --ctx-size 32768 \
  --cache-type-k q8_0 \
  --cache-type-v q8_0 \
  --flash-attn on \
  --parallel 1 \
  --predict 16384 \
  --temp 1.0 \
  --top-p 0.95 \
  --top-k 20 \
  --min-p 0 \
  --reasoning-format deepseek \
  --chat-template-kwargs '{"reasoning_effort":"medium"}' \
  --presence-penalty 0.0 \
  --repeat-penalty 1.0 \
  --jinja
