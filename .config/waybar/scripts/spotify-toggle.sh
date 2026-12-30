#!/bin/bash

set -euo pipefail

spotify_info=$(hyprctl -j clients | python3 -c '
import json, sys
for client in json.load(sys.stdin):
    if client.get("class", "").lower() == "spotify" or client.get("initialClass", "").lower() == "spotify":
        workspace = client.get("workspace", {})
        print(client["address"] + "\t" + str(workspace.get("name", workspace.get("id", ""))))
        break
')

spotify_addr=""
spotify_ws=""
if [[ -n "$spotify_info" ]]; then
  IFS=$'\t' read -r spotify_addr spotify_ws <<< "$spotify_info"
fi

if [[ -z "$spotify_addr" ]]; then
  spotify >/dev/null 2>&1 &
  exit 0
fi

window="address:${spotify_addr}"
if [[ "$spotify_ws" == "special:spotify_hide" ]]; then
  # return from the special workspace to workspace 1
  hyprctl dispatch "hl.dsp.window.move({workspace = \"1\", window = \"${window}\", follow = true})"
  hyprctl dispatch "hl.dsp.focus({window = \"${window}\"})"
else
  hyprctl dispatch "hl.dsp.window.move({workspace = \"special:spotify_hide\", window = \"${window}\", follow = false})"
fi
