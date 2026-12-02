#!/bin/bash

source "$CONFIG_DIR/scripts/config.sh"

# Icons are SF Symbols (battery.*), rendered by SF Pro.
BATT="$(pmset -g batt)"
PERCENTAGE="$(echo "$BATT" | grep -Eo "\d+%" | cut -d% -f1)"
CHARGING="$(echo "$BATT" | grep 'AC Power')"

if [ "$PERCENTAGE" = "" ]; then
  exit 0
fi

case "$PERCENTAGE" in
  9[0-9] | 100) ICON="􀛨" ;;  # battery.100
  [6-8][0-9])   ICON="􀺸" ;;  # battery.75
  [3-5][0-9])   ICON="􀺶" ;;  # battery.50
  [1-2][0-9])   ICON="􀛩" ;;  # battery.25
  *)            ICON="􀛪" ;;  # battery.0
esac

COLOR=$FG
if [ -n "$CHARGING" ]; then
  ICON="􀢋"                   # battery.100.bolt
elif [ "$PERCENTAGE" -lt 20 ]; then
  COLOR=$RED
fi

sketchybar --set "$NAME" icon="$ICON" icon.color="$COLOR"
