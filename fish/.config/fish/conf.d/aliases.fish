# ~/.config/fish/conf.d/aliases.fish
# Aliases / abbreviations. conf.d files are auto-sourced by fish.

# ── Modern replacements ───────────────────────────────────────────────
alias ls  'eza --group-directories-first'
alias ll  'eza -l --group-directories-first --git'
alias la  'eza -la --group-directories-first --git'
alias lt  'eza --tree --level=2'

# ── Git ───────────────────────────────────────────────────────────────
alias g   'git'
alias gs  'git status -sb'
alias gd  'git diff'
alias gl  'git log --oneline --graph -20'
alias lg  'lazygit'

# ── tmux ──────────────────────────────────────────────────────────────
alias t   'tmux new -A -s main'   # attach to "main" or create it
alias tls 'tmux ls'

# ── Containers ────────────────────────────────────────────────────────
alias d  'docker'
alias dc 'docker compose'
