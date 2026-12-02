#!/bin/bash

source "$CONFIG_DIR/scripts/config.sh"

sketchybar --set "$NAME" \
  label="$(date '+%a %b %-d  %H:%M')"  # macOS style, 24-hour: Wed Dec 2  10:23
