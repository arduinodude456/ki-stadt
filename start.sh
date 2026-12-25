#!/bin/sh
# KI-Stadt lokal starten.  sh start.sh  (schnell)  |  sh start.sh gemma4  (klüger, langsamer)
cd "$(dirname "$0")"
export PATH="$HOME/.local/bin:$PATH"
command -v llama >/dev/null || curl -LsSf https://llama.app/install.sh | sh
M=ggml-org/gemma-3-1b-it-GGUF
[ "$1" = gemma4 ] && M=google/gemma-4-E2B-it-qat-q4_0-gguf
(sleep 3; xdg-open ki-stadt.html) >/dev/null 2>&1 &
exec llama serve -hf "$M" --no-mmproj -c 4096 --port 8080
