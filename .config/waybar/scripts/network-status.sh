#!/bin/bash

eth_up=$(nmcli -t -f TYPE,STATE d 2>/dev/null | grep "^ethernet:connected" | head -1)
wifi_up=$(nmcli -t -f TYPE,STATE d 2>/dev/null | grep "^wifi:connected" | head -1)

if [ -n "$eth_up" ]; then
  echo '{"text": "󰌗", "tooltip": "Ethernet", "class": "ethernet"}'
elif [ -n "$wifi_up" ]; then
  echo '{"text": "󰤨", "tooltip": "Wi-Fi", "class": "wifi"}'
else
  echo '{"text": "󰤭", "tooltip": "Disconnected", "class": "disconnected"}'
fi
