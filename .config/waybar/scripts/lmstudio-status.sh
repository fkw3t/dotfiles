#!/bin/bash

set -u

if pgrep -f "/home/eliabnertxmq/.lmstudio" >/dev/null 2>&1; then
  pid=$(pgrep -f "llama-server.*--port" | head -1)
  if [[ -n "$pid" ]]; then
    echo '{"text": "running", "tooltip": "LM Studio", "class": "running"}'
  else
    echo '{"text": "", "tooltip": "LM Studio", "class": "stopped"}'
  fi
else
  echo '{"text": "", "tooltip": "LM Studio", "class": "stopped"}'
fi
