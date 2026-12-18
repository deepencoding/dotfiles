#!/usr/bin/env bash
# bootstrap.sh — fresh machine → working setup.
# macOS only. Bash, not fish: fish is interactive-only.
# Idempotent: safe to re-run any time.

set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

info()  { printf '\033[1;34m==>\033[0m %s\n' "$*"; }
ok()    { printf '\033[1;32m ✓ \033[0m %s\n' "$*"; }

# ── 1. Homebrew ───────────────────────────────────────────────────────
if ! command -v brew >/dev/null 2>&1; then
  info "Installing Homebrew..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi
ok "Homebrew present"

# ── 2. Packages ───────────────────────────────────────────────────────
info "Installing packages from Brewfile..."
brew bundle --file="$DOTFILES/Brewfile"
ok "Packages installed"

# ── 3. Stow the dotfiles ──────────────────────────────────────────────
PACKAGES=(fish ghostty nvim tmux git starship ssh claude agents)

info "Symlinking configs with stow: ${PACKAGES[*]}"
cd "$DOTFILES"
for pkg in "${PACKAGES[@]}"; do
  stow --restow --target="$HOME" "$pkg"
done
ok "Dotfiles linked"

# ── 4. fish as default shell ──────────────────────────────────────────
FISH_PATH="$(command -v fish)"
if ! grep -q "$FISH_PATH" /etc/shells; then
  info "Adding fish to /etc/shells (needs sudo)"
  echo "$FISH_PATH" | sudo tee -a /etc/shells >/dev/null
fi
if [ "$SHELL" != "$FISH_PATH" ]; then
  info "Setting fish as login shell (needs password)"
  chsh -s "$FISH_PATH"
fi
ok "fish is the login shell"

# ── 5. macOS: Option+1..4 → Desktop 1..4, keep Spaces in fixed order ──
# Symbolic hotkeys 118-121 = "Switch to Desktop N"; 524288 = Option.
for n in 1 2 3 4; do
  defaults write com.apple.symbolichotkeys AppleSymbolicHotKeys -dict-add $((117 + n)) \
    "<dict><key>enabled</key><true/><key>value</key><dict><key>parameters</key><array><integer>$((48 + n))</integer><integer>$((17 + n))</integer><integer>524288</integer></array><key>type</key><string>standard</string></dict></dict>"
done
defaults write com.apple.dock mru-spaces -bool false
/System/Library/PrivateFrameworks/SystemAdministration.framework/Resources/activateSettings -u
killall Dock
ok "Option+1..4 switches Desktops"

# ── 6. Out-of-repo local files (never committed) ──────────────────────
touch_if_missing() {
  if [ ! -f "$1" ]; then
    printf '%s\n' "$2" > "$1"
    ok "Created $1 (untracked — put private values here)"
  fi
}
mkdir -p "$HOME/.config/fish" "$HOME/.ssh"
chmod 700 "$HOME/.ssh"
touch_if_missing "$HOME/.config/fish/secrets.fish" "# API keys / tokens go here. NEVER commit this file."
touch_if_missing "$HOME/.gitconfig.local"          "[user]
    name = YOUR NAME
    email = YOUR@EMAIL"
touch_if_missing "$HOME/.ssh/config.local"         "# Machine-specific SSH hosts go here."
chmod 600 "$HOME/.ssh/config.local"

# ── 7. Post-install notes ─────────────────────────────────────────────
echo
info "Done. Manual steps remaining:"
echo "  1. Edit ~/.gitconfig.local with your real name/email"
echo "  2. Open a NEW Ghostty window so fish + starship load"
echo "  3. First 'nvim' launch installs plugins automatically — let it finish, then :Mason to watch LSPs install"
echo "  4. colima start   # when you need containers"
echo "  5. Mission Control (Ctrl-Up) → + until 4 desktops; Dock icon right-click → Options → Assign To Desktop N"
