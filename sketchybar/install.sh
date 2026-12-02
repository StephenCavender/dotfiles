#!/bin/bash
#
# Symlink ~/.config/sketchybar to this directory so edits here take effect on
# `sketchybar --reload` without re-running the installer.

set -e

SOURCE_DIR="$(cd "$(dirname "$0")" && pwd)"
TARGET_DIR="$HOME/.config/sketchybar"

mkdir -p "$HOME/.config"

# Earlier versions of this installer copied files; move any real directory aside.
if [ -d "$TARGET_DIR" ] && [ ! -L "$TARGET_DIR" ]; then
  mv "$TARGET_DIR" "$TARGET_DIR.bak.$(date +%Y%m%d%H%M%S)"
  echo "  backed up existing $TARGET_DIR"
fi

ln -sfn "$SOURCE_DIR" "$TARGET_DIR"
echo "› sketchybar config linked"

# Reload a running bar so changes show immediately.
if pgrep -x sketchybar > /dev/null; then
  sketchybar --reload
fi
