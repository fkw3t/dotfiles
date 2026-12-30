#!/bin/bash

set -u

clients=$(hyprctl -j clients 2>/dev/null) || {
  echo "Não foi possível consultar as janelas do Hyprland." >&2
  exit 1
}

lmstudio_info=$(printf '%s' "$clients" | python3 -c '
import json, sys
try:
    for client in json.load(sys.stdin):
        title = (client.get("title") or "").lower()
        klass = (client.get("class") or "").lower()
        initial = (client.get("initialClass") or "").lower()
        if "lm studio" in title or "lmstudio" in klass or "lmstudio" in initial:
            ws = client.get("workspace") or {}
            print(str(client.get("address", "")) + "\t" + str(ws.get("name", "")))
            break
except Exception:
    pass
' 2>/dev/null)

if [[ -z "$lmstudio_info" ]]; then
  echo "Janela do LM Studio não encontrada no Hyprland." >&2
  exit 1
fi

IFS=$'\t' read -r address workspace <<< "$lmstudio_info"
if [[ -z "$address" ]]; then
  echo "Não consegui identificar a janela do LM Studio." >&2
  exit 1
fi
window="address:${address}"

if [[ "$workspace" == "special:lmstudio_hide" ]]; then
  hyprctl dispatch "hl.dsp.window.move({workspace = \"1\", window = \"${window}\", follow = true})" &&
  hyprctl dispatch "hl.dsp.focus({window = \"${window}\"})"
else
  hyprctl dispatch "hl.dsp.window.move({workspace = \"special:lmstudio_hide\", window = \"${window}\", follow = false})"
fi
