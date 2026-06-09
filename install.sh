#!/usr/bin/env bash
# Complete setup for a new Mac. Idempotent — safe to re-run; skips what's present.
# Run from inside the extracted setup-transfer/ dir:
#   bash install.sh
set -euo pipefail
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

have() { command -v "$1" >/dev/null 2>&1; }
step() { printf '\n==> %s\n' "$*"; }

# ---------------------------------------------------------------- Homebrew
step "Homebrew"
if ! have brew; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi
eval "$(/opt/homebrew/bin/brew shellenv)"

# -------------------------------------------------- brew-managed tools/apps
step "Brew tools (starship, lsd, bat, fastfetch, go, python, pnpm)"
for f in starship lsd bat fastfetch go python pnpm; do
  brew list --formula "$f" >/dev/null 2>&1 || brew install "$f"
done
step "Brew casks (ghostty, orbstack, kitty)"
for c in ghostty orbstack kitty; do
  brew list --cask "$c" >/dev/null 2>&1 || brew install --cask "$c"
done

# ----------------------------------------------------- runtimes (own installers)
step "Rust (rustup) — provides ~/.cargo/env"
have rustc || curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y

step "Bun"
have bun || curl -fsSL https://bun.sh/install | bash

# ----------------------------------------------------------------- oh-my-zsh
step "Oh My Zsh (own installer — no brew formula exists)"
if [ ! -d "$HOME/.oh-my-zsh" ]; then
  RUNZSH=no CHSH=no sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
fi
ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"
[ -d "$ZSH_CUSTOM/plugins/zsh-autosuggestions" ]     || git clone https://github.com/zsh-users/zsh-autosuggestions     "$ZSH_CUSTOM/plugins/zsh-autosuggestions"
[ -d "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting" ] || git clone https://github.com/zsh-users/zsh-syntax-highlighting "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting"

# ------------------------------------------------- shell config (AFTER omz)
step "Placing shell config (overwrites OMZ's template .zshrc)"
cp "$HERE/.zshrc" "$HERE/.zprofile" "$HERE/.zshenv" "$HERE/.bash_profile" "$HERE/.profile" "$HOME/"

# ------------------------------------------------------------------- fonts
step "Installing fonts"
cp "$HERE"/fonts/* "$HOME/Library/Fonts/"

# ----------------------------------------------------------------- Ghostty
step "Ghostty config + shaders"
mkdir -p "$HOME/Library/Application Support/com.mitchellh.ghostty" "$HOME/.config/ghostty"
cp "$HERE/ghostty/config" "$HOME/Library/Application Support/com.mitchellh.ghostty/config"
cp -R "$HERE/ghostty/shaders" "$HOME/.config/ghostty/shaders"

step "Done."
echo "    Open a fresh Ghostty window (or run: exec zsh)."
echo "    Still manual if you use them: anaconda, antigravity, amp, opencode,"
echo "    and the bird X/Twitter tokens (left out on purpose)."
