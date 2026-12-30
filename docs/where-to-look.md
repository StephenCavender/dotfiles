# Where to look

| Task | Location |
|------|----------|
| Add a shell alias | `zsh/aliases.zsh` or `system/aliases.zsh` |
| Add PATH entry | `system/_path.zsh` |
| Add env var | `system/env.zsh` |
| Add zsh function | `functions/` (autoloaded) |
| Add Homebrew package | `Brewfile` |
| Add macOS default | `macos/set-defaults.sh` |
| Add launchd agent | `macos/startup-config.sh` |
| Add new tool config | New subdirectory with `*.symlink` and/or `install.sh` (never a top-level file) |
| Add opencode command | `opencode/command/<name>.md` |
| Add agent skill | `.agents/skills/<name>/SKILL.md` then run `.agents/install.sh` |
| Update third-party skills | `npx skills update -g`, then review `git diff .agents` before committing. Never edit them in place |
| Change how agent output is written for me | "Writing for me" in `.agents/AGENTS.md` (rules grow via the `unclear` skill) |
| Change package cooldown window | `supply-chain/` (npm/pnpm/bun/pip minimum release age) |
