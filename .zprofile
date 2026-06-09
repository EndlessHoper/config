# Load Homebrew environment
eval "$(/opt/homebrew/bin/brew shellenv)"

# pipx user bin
export PATH="$PATH:$HOME/Library/Python/3.9/bin"

# OrbStack CLI integration
source ~/.orbstack/shell/init.zsh 2>/dev/null || :
