# dotfiles

macOS only (Apple Silicon).

**Stack:** fish · Ghostty · Starship · Stow · Brewfile · Neovim · tmux · Colima · lazygit · delta · fzf/rg/fd/zoxide/bat/eza

## Windows: one job per layer

| Layer | Owns | Keys |
|---|---|---|
| macOS | apps, desktops, snapping | `Cmd-Tab`, `Opt-1..4` desktop, `Fn-Ctrl-arrows` snap |
| Raycast | launch apps, find files | `Cmd-Space` |
| Ghostty | terminal tabs + splits | `Cmd-T`, `Cmd-D`, `Cmd-[ ]` |
| tmux | SSH / remote only, never local | `C-b` |
| nvim | editing only | `Space ff`, `Space fg` |

Pin apps to desktops: Dock icon right-click → Options → Assign To → Desktop N.

## Install

```bash
git clone <your-remote> ~/dotfiles
cd ~/dotfiles
./bootstrap.sh
```

Idempotent — re-run whenever.

## How it works

**Stow.** Each top-level directory is a package mirroring `$HOME`.
`stow fish` symlinks `fish/.config/fish/*` → `~/.config/fish/*`. Edit in the
repo, the live config changes instantly. To adopt an existing file: move it
into the matching package path, then `stow --restow <pkg>`.

**Live symlinks = live branch.** `claude/` is linked into `~/.claude`, so
switching branches in `~/dotfiles` changes Claude's live config. Work on
other branches in a worktree, keep `~/dotfiles` on `main`.

**Secrets: out of repo.** Untracked local files, sourced/included if present:

| File | Holds |
|---|---|
| `~/.config/fish/secrets.fish` | API keys, tokens, work env vars |
| `~/.gitconfig.local` | git name/email |
| `~/.ssh/config.local` | machine-specific SSH hosts |

SSH keys are never in the repo.

**fish vs bash.** fish is the interactive shell only. Scripts are
`#!/usr/bin/env bash`.

## Layout

```
dotfiles/
├── Brewfile       # every installed tool
├── bootstrap.sh   # fresh machine → working setup
├── fish/          # shell config, aliases
├── ghostty/       # terminal
├── starship/      # prompt
├── nvim/          # single init.lua
├── tmux/          # SSH / remote only
├── git/           # gitconfig (delta) + global ignore
├── ssh/           # ssh config (keys NEVER here)
├── claude/        # Claude Code settings, CLAUDE.md, own skills
└── agents/        # .skill-lock.json: third-party skills manifest
```

## Skills

- **Own, personal:** `claude/.claude/skills/` (stowed with `claude`).
- **Work:** branch `work`, package `claude-work`. Local only, never pushed (this repo is public). See that branch's README.
- **Third-party:** not vendored. `~/.agents/.skill-lock.json` records sources; reinstall with `npx skills add <source>`. Copied by hand, not in the lockfile: `impeccable`, `product-designer`, `sentry-cli`.

## Maintenance

- New tool: add to `Brewfile`, `brew bundle`, commit.
- New config: create the package dir mirroring `$HOME`, `stow <pkg>`, commit.
