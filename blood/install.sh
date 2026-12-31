#!/bin/bash
#
# Install the Blood toolchain (https://blood-lang.org) and link its agent skill.
# Update later with `blood update`.

set -e

BLOOD_SKILL="$HOME/.blood/default/share/skill"

if [ ! -x "$HOME/.blood/bin/blood" ]; then
  curl -fsSL https://blood-lang.org/install.sh | sh
fi

# Link the skill shipped with the toolchain, not a copy: it follows `blood update`
# and always matches the installed compiler. Claude Code needs its own link.
mkdir -p "$HOME/.agents/skills" "$HOME/.claude/skills"
ln -sfn "$BLOOD_SKILL" "$HOME/.agents/skills/blood"
ln -sfn "$HOME/.agents/skills/blood" "$HOME/.claude/skills/blood"

echo "  blood installed, skill linked"
