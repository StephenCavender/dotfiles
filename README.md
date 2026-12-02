# Stephen Cavender's Dotfiles

[dotfile setup](https://dotfiles.github.io) forked from [dan holman's dotfiles](https://github.com/holman/dotfiles). Be sure to read his [post](https://zachholman.com/2010/08/dotfiles-are-meant-to-be-forked) on the subject.

## Quick Start

```bash
curl -fsSL https://raw.githubusercontent.com/StephenCavender/dotfiles/master/install.sh | sh
```

The script installs Xcode Command Line Tools, clones the repo, and runs `./script/bootstrap`.

Or manually:

```bash
git clone https://github.com/StephenCavender/dotfiles.git ~/.dotfiles
cd ~/.dotfiles
./script/bootstrap
```

Manual steps after bootstrap:

- Sign in to the App Store before bootstrap so `mas` entries in the Brewfile install
- `gh auth login`, then re-run `gh/install.sh` for gh extensions
- Rex Beta: download manually (not on Homebrew)
- Work machine only: `./script/install --work` to add Brewfile.work

## Features

### AI Agent Toolkit

Skills and universal rules live in a harness-neutral `.agents/` directory so multiple coding agents (OpenCode, [pi](https://pi.dev), Claude Code, Gemini CLI) can share one source of truth. OpenCode-specific commands stay under `opencode/`.

- **Skills** (`.agents/skills/`): `audit-context` (trim agent instruction bloat), `clarify` (Socratic interrogation), `github-cli` (gh CLI in place of the GitHub MCP), `init-agents` (scaffold AGENTS.md), `plan`, `refine`, `reground`, `tdd-loop`
- **Commands** (`opencode/command/`): `review`, `security-audit`, `a11y-audit`, `remove-slop`, `commit`, `spec`, plus the caveman set (`caveman`, `caveman-commit`, `caveman-review`, `caveman-help`)
- **Universal rules** (`.agents/AGENTS.universal.md`): one canonical ruleset. `.agents/install.sh` symlinks it into each harness's global config under whatever filename that harness reads — `~/.config/opencode/AGENTS.md`, `~/.pi/agent/AGENTS.md`, `~/.claude/CLAUDE.md`, `~/.gemini/GEMINI.md`.
- **Harnesses**: `opencode/` wires its commands, `pi/` its settings; both share `.agents/skills`. pi is installed separately via `curl -fsSL https://pi.dev/install.sh | sh`.

### Shell Environment

- **Zsh** with powerline-style prompt (Starship), [eza](https://eza.rocks) aliases replacing legacy `ls`, and extensive aliases (`mkd`, `diff`, `v`, `ka`, `k`, `lg`, `dates`, and more)
- **LazyGit** integration for terminal-based Git browsing

### Editor & Terminal

- **Neovim** — LazyVim distribution, tracked in-repo with autocmds, transparent Tokyo Night theme
- **Ghostty** — terminal emulator config with TokyoNight Night theme, JetBrains Mono, custom padding and window decorations
- **Tmux** — transparent background, sensible defaults
- **Vim & Zed** — additional editor configs

### Git Workflow

Custom scripts for branch management, conflict resolution, and productivity:

- `git-fuzzy-checkout` / `git-fuzzy-merge` — interactive branch selection
- `git-promote` — promote branch through environments
- `git-clone-worktree` — clone into isolated worktree
- `git-nuke` — clean up stale branches

### macOS Optimization

- **System Settings**: Automated macOS defaults for better developer experience
- **Debloat**: `debloat/install.sh` deletes the preinstalled Apple apps listed in `debloat/apps`, empties and auto-hides the Dock, and turns off Siri and Game Center (`DRY_RUN=1` to preview)
- **Path Management**: Intelligent PATH configuration for all tools
- **Completion**: Comprehensive tab completion for shells and tools

## Structure

```
.dotfiles/
├── install.sh          # Remote bootstrap (curl pipe)
├── .rules              # Repo guide (symlinked as AGENTS.md / CLAUDE.md / GEMINI.md)
├── .agents/            # Harness-neutral skills + universal rules (shared)
├── opencode/           # OpenCode commands + install.sh
├── pi/                 # pi config + install.sh
├── docs/               # Coding philosophy — loaded on demand, not every session
├── bin/                # Custom scripts and utilities
├── script/             # Installation and setup scripts
├── system/             # PATH, env, and aliases sourced by zsh
├── functions/          # Autoloaded zsh functions
├── macos/              # System defaults + launchd agents
├── supply-chain/       # Package manager cooldown windows
├── zsh/ git/ nvim/ vim/ ghostty/ tmux/ zed/
└── ...                 # One directory per tool, each with install.sh and/or *.symlink
```

## Management

```bash
bin/dot                 # Pull latest + run install + update brew
bin/dot -e              # Open dotfiles directory in $EDITOR
```

## Inspiration

- [Kainoa-h/MacSetup](https://github.com/Kainoa-h/MacSetup)
- [Zack Reed's dotfiles](https://github.com/rubylaser/dotfiles)
- [paulalden's dotfiles](https://github.com/paulalden/dotfiles) — Sketchybar configuration
- [Joel Hooks](https://github.com/joelhooks/dotfiles)
