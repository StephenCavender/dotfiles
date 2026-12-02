#!/bin/bash

source "$CONFIG_DIR/scripts/config.sh"

# FOCUSED_WORKSPACE is only passed on aerospace_workspace_change; query otherwise.
FOCUSED="${FOCUSED_WORKSPACE:-$(aerospace list-workspaces --focused)}"
WINDOWS="$(aerospace list-windows --workspace "$1" --count 2>/dev/null)"

# Three levels, no background: focused is full white, workspaces with windows
# are muted, empty ones are dim.
if [ "$1" = "$FOCUSED" ]; then
  ICON_COLOR=$FG
elif [ "${WINDOWS:-0}" -gt 0 ]; then
  ICON_COLOR=$MUTED
else
  ICON_COLOR=$DIM
fi

sketchybar --set "$NAME" icon.color="$ICON_COLOR"
