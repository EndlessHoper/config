fastfetch --logo small

. "$HOME/.cargo/env"

export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

eval "$(/opt/homebrew/bin/brew shellenv)"

export PATH="$HOME/Library/Python/3.11/bin:$PATH"
export PATH="$HOME/.antigravity/antigravity/bin:$PATH"
export PATH="$HOME/.local/bin:$PATH"
export PATH="$HOME/bin:$PATH"
export PATH="$PATH:$HOME/Library/Python/3.9/bin"
export PATH="$HOME/go/bin:$PATH"
export PATH="$HOME/.amp/bin:$PATH"
export PATH="$HOME/.opencode/bin:$PATH"

# pnpm
export PNPM_HOME="$HOME/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac

export PATH="/usr/bin:/bin:/usr/sbin:/sbin:$PATH"

# Oh My Zsh
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME=""  # disabled — using Starship
plugins=(
  git
  z
  docker
  npm
  python
  brew
  macos
  aliases
  zsh-autosuggestions
  zsh-syntax-highlighting
)
source $ZSH/oh-my-zsh.sh

# Starship prompt (must come after OMZ)
eval "$(starship init zsh)"

# lsd aliases (override OMZ's ls aliases)
alias ls="lsd --group-directories-first"
alias ll="lsd -lh"
alias la="lsd -lha"

# Smart cat: images with kitty icat, text with bat
cat() {
  if [[ -f "$1" ]] && [[ "$1" =~ \.svg$ ]]; then
    rsvg-convert "$1" | /Applications/kitty.app/Contents/MacOS/kitten icat
  elif [[ -f "$1" ]] && file --mime-type "$1" | grep -q "image/"; then
    /Applications/kitty.app/Contents/MacOS/kitten icat "$1"
  else
    bat "$@"
  fi
}

# bun completions
[ -s "$HOME/.bun/_bun" ] && source "$HOME/.bun/_bun"

alias dangerclaude="claude --dangerously-skip-permissions"
alias python="python3"

# OrbStack
source ~/.orbstack/shell/init.zsh 2>/dev/null || :

export CLAUDE_CODE_NO_FLICKER=1
