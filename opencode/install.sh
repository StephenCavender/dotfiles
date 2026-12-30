#!/bin/bash
set -e

# Install OpenCode commands to ~/.config/opencode/
#
# OpenCode reads skills from ~/.agents/skills itself, so they need no link here.
# Commands stay opencode-specific (their format is not portable).
#
# Universal rules are NOT wired here — .agents/install.sh owns that for every
# harness, so the symlink logic lives in one place instead of four.

OPENCODE_DIR="$(cd "$(dirname "$0")" && pwd)"
CONFIG_DIR="$HOME/.config/opencode"

mkdir -p "$CONFIG_DIR"

# Install commands (opencode-specific format)
echo "› Installing commands"
rm -rf "$CONFIG_DIR/commands"
ln -sf "$OPENCODE_DIR/command" "$CONFIG_DIR/commands"

# Older installs linked the skills here too, which registered them twice.
if [ -L "$CONFIG_DIR/skills" ]; then rm "$CONFIG_DIR/skills"; fi


echo "✅ OpenCode configured"
echo "   Commands: $CONFIG_DIR/commands/  (opencode-specific)"
echo "   Skills:   ~/.agents/skills (read natively)"
echo "   Rules:    handled by .agents/install.sh (shared)"
