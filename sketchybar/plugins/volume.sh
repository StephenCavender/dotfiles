#!/bin/bash

source "$CONFIG_DIR/scripts/config.sh"

# Icons are SF Symbols (speaker.*), rendered by SF Pro.
if [ "$SENDER" = "volume_change" ]; then
  case "$INFO" in
    [6-9][0-9] | 100) ICON="􀊩" ;;  # speaker.wave.3.fill
    [3-5][0-9])       ICON="􀊧" ;;  # speaker.wave.2.fill
    [1-9] | [1-2][0-9]) ICON="􀊥" ;;  # speaker.wave.1.fill
    *)                ICON="􀊣" ;;  # speaker.slash.fill
  esac

  sketchybar --set "$NAME" icon="$ICON"
fi
