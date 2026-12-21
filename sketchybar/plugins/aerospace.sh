#!/bin/bash

# Recolors every workspace item in one pass. Args: the workspace ids that have
# a space.<id> item. Runs once per event from a single hidden item, so each
# event costs at most 2 aerospace calls instead of 1-2 per workspace; a burst of
# per-workspace calls made fast switching lag behind the queued calls.

source "$CONFIG_DIR/scripts/config.sh"

# FOCUSED_WORKSPACE is only passed on aerospace_workspace_change; query otherwise.
FOCUSED="${FOCUSED_WORKSPACE:-$(aerospace list-workspaces --focused)}"
OCCUPIED=" $(aerospace list-windows --all --format '%{workspace}' 2>/dev/null | tr '\n' ' ') "

# Three levels, no background: focused is full white, workspaces with windows
# are muted, empty ones are dim.
args=()
for sid in "$@"; do
  if [ "$sid" = "$FOCUSED" ]; then
    color=$FG
  elif [[ "$OCCUPIED" == *" $sid "* ]]; then
    color=$MUTED
  else
    color=$DIM
  fi
  args+=(--set "space.$sid" icon.color="$color")
done

sketchybar "${args[@]}"
