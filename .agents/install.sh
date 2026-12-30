#!/bin/bash
#
# Wire the shared agent rules and skills into every installed harness.
#
# ~/.agents is a symlink to this directory, so ~/.agents/AGENTS.md and
# ~/.agents/skills are the source of truth and stay under version control.
#
# Rules, one link per harness under the filename it reads:
#   Claude Code   ~/.claude/CLAUDE.md
#   OpenCode      ~/.config/opencode/AGENTS.md
#   pi            ~/.pi/agent/AGENTS.md
#   Antigravity   ~/.gemini/GEMINI.md
#
# Skills: OpenCode and pi read ~/.agents/skills themselves. Only Claude Code
# needs links, one per skill, because other sources install there too.

set -e

AGENTS_DIR="$(cd "$(dirname "$0")" && pwd -P)"
AGENTS_LINK="$HOME/.agents"
RULES="$AGENTS_LINK/AGENTS.md"
CLAUDE_SKILLS="$HOME/.claude/skills"

TARGETS=(
  "$HOME/.claude/CLAUDE.md"
  "$HOME/.config/opencode/AGENTS.md"
  "$HOME/.pi/agent/AGENTS.md"
  "$HOME/.gemini/GEMINI.md"
)

# Never clobber a real file or directory: it may hold something not in here.
link() {
  local target="$1" dest="$2"
  if [ -L "$dest" ]; then
    [ "$(readlink "$dest")" = "$target" ] && return 0
  elif [ -e "$dest" ]; then
    echo "  !! $dest exists and is not a symlink, leaving it alone" >&2
    return 1
  fi
  mkdir -p "$(dirname "$dest")"
  ln -sfn "$target" "$dest"
  echo "  linked: $dest"
}

if ! link "$AGENTS_DIR" "$AGENTS_LINK"; then
  echo "     Merge it into $AGENTS_DIR, move it away, then re-run." >&2
  exit 1
fi

for dest in "${TARGETS[@]}"; do
  link "$RULES" "$dest" || true
done

for skill in "$AGENTS_DIR"/skills/*/; do
  name="$(basename "$skill")"
  [ "$name" = rex ] && continue # `rex skill setup` installs its own Claude copy
  dest="$CLAUDE_SKILLS/$name"
  # A link to another source is that owner's call, not ours.
  # `npx skills` writes relative links to the same place; those are fine.
  [ "$dest" -ef "$AGENTS_LINK/skills/$name" ] && continue
  if [ -L "$dest" ] && [ "$(readlink "$dest")" != "$AGENTS_LINK/skills/$name" ]; then
    echo "  !! $dest links elsewhere, leaving it alone" >&2
    continue
  fi
  link "$AGENTS_LINK/skills/$name" "$dest" || true
done

# Drop our links whose skill was removed.
for dest in "$CLAUDE_SKILLS"/*; do
  [ -L "$dest" ] && [ ! -e "$dest" ] || continue
  case "$(readlink "$dest")" in
    "$AGENTS_LINK"/skills/* | ../../.agents/skills/*) rm "$dest"; echo "  removed: $dest" ;;
  esac
done

echo "✅ Agent rules and skills wired -> ~/.agents"
