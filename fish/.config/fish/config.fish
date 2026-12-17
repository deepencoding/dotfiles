# ~/.config/fish/config.fish
# Interactive shell config. Scripts live in bash — fish is for the prompt only.

# ── Homebrew (Apple Silicon) ──────────────────────────────────────────
/opt/homebrew/bin/brew shellenv | source

# ── PATH extras ───────────────────────────────────────────────────────
fish_add_path -g ~/.local/bin

# ── Environment ───────────────────────────────────────────────────────
set -gx EDITOR nvim
set -gx VISUAL nvim
set -gx PAGER less

# fzf: use fd, respect .gitignore
set -gx FZF_DEFAULT_COMMAND 'fd --type f --hidden --follow --exclude .git'
set -gx FZF_CTRL_T_COMMAND $FZF_DEFAULT_COMMAND

# ── Interactive-only setup ────────────────────────────────────────────
if status is-interactive
    # Prompt
    starship init fish | source

    # Smarter cd (z / zi)
    zoxide init fish | source

    # fzf keybindings: Ctrl-T files, Ctrl-R history, Alt-C cd
    fzf --fish | source

    # No greeting
    set -g fish_greeting
end

# ── Secrets: OUT OF REPO ──────────────────────────────────────────────
# Put API keys / tokens in ~/.config/fish/secrets.fish (git-ignored, never
# stowed, never committed). Sourced only if present.
if test -f ~/.config/fish/secrets.fish
    source ~/.config/fish/secrets.fish
end
