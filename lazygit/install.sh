#!/bin/bash
#
# Symlink lazygit config so edits land in the repo.

set -e

SOURCE_DIR="$(cd "$(dirname "$0")" && pwd)"
# macOS default is ~/Library/Application Support/lazygit; ask lazygit rather than hardcode it
TARGET_DIR="$(lazygit --print-config-dir)"
dst="$TARGET_DIR/config.yml"

mkdir -p "$TARGET_DIR"
# Preserve a pre-existing real file once before replacing it with the link
if [ -e "$dst" ] && [ ! -L "$dst" ]; then
    mv "$dst" "$dst.bak.$(date +%Y%m%d%H%M%S)"
fi
ln -sfn "$SOURCE_DIR/config.yml" "$dst"

echo "› lazygit config linked"
