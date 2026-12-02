#!/bin/bash

source "$CONFIG_DIR/scripts/config.sh"

# SF Symbols, rendered by SF Pro.
ICON_DISCONNECTED="􀙈"  # wifi.slash
ICON_CONNECTED="􀙇"     # wifi

update() {
  ssid=$(ipconfig getsummary $(networksetup -listallhardwareports |
    awk '/Hardware Port: Wi-Fi/{getline; print $2}') 2>/dev/null |
    awk -F ' SSID : ' '/ SSID : / {print $2}')

  if [ -z "$ssid" ]; then
    LABEL="Disconnected"
    ICON=$ICON_DISCONNECTED
    COLOR=$RED
  else
    LABEL=$ssid
    ICON=$ICON_CONNECTED
    COLOR=$FG
  fi

  sketchybar --set $NAME \
    icon="$ICON" \
    label="$LABEL" \
    label.color="$COLOR"
}

click() {
  CURRENT_WIDTH="$(sketchybar --query $NAME | jq -r .label.width)"

  WIDTH=0
  if [ "$CURRENT_WIDTH" -eq "0" ]; then
    WIDTH=dynamic
  fi

  sketchybar --animate sin 20 --set $NAME label.width="$WIDTH"
}

case "$SENDER" in
"wifi_change")
  update
  ;;
"mouse.clicked")
  click
  ;;
*)
  update
  ;;
esac
