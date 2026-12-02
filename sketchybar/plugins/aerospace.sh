#!/bin/bash

source "$CONFIG_DIR/scripts/config.sh"

# FOCUSED_WORKSPACE is only passed on aerospace_workspace_change; query otherwise.
FOCUSED="${FOCUSED_WORKSPACE:-$(aerospace list-workspaces --focused)}"
WINDOWS="$(aerospace list-windows --workspace "$1" --count 2>/dev/null)"

# Workspaces with windows are bright; empty ones are dimmed.
if [ "${WINDOWS:-0}" -gt 0 ] || [ "$1" = "$FOCUSED" ]; then
  ICON_COLOR=$FG
else
  ICON_COLOR=$MUTED
fi

# The focused workspace gets a translucent pill (styled in sketchybarrc).
if [ "$1" = "$FOCUSED" ]; then
  HIGHLIGHTED=on
else
  HIGHLIGHTED=off
fi

sketchybar --set "$NAME" icon.color="$ICON_COLOR" background.drawing="$HIGHLIGHTED"
