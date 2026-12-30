#!/bin/bash

player_status=$(playerctl -p spotify status 2>/dev/null)

if [ "$player_status" = "Playing" ]; then
  artist=$(playerctl -p spotify metadata artist 2>/dev/null)
  title=$(playerctl -p spotify metadata title 2>/dev/null)
  tooltip="$title - $artist"
  class="playing"
elif [ "$player_status" = "Paused" ]; then
  artist=$(playerctl -p spotify metadata artist 2>/dev/null)
  title=$(playerctl -p spotify metadata title 2>/dev/null)
  tooltip="$title - $artist (Paused)"
  class="paused"
else
  tooltip="Spotify"
  class="stopped"
fi

echo "{\"text\": \"\", \"tooltip\": \"$tooltip\", \"class\": \"$class\"}"
