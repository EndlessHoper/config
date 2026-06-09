# config

My macOS terminal setup — Ghostty + zsh. Clone this on a new Mac and run the
installer to reproduce the whole environment (shell, prompt, fonts, Ghostty
config, shaders).

> No secrets or personal data live in this repo. Auth tokens, SSH tunnels, and
> machine-specific bits are deliberately left out — add those by hand after.

## What's inside

| Path | What it is |
|------|------------|
| `install.sh` | One-shot, idempotent installer (safe to re-run) |
| `.zshrc` | zsh config — Oh My Zsh, Starship, aliases, helper functions |
| `.zprofile` `.zshenv` | login/env setup (Homebrew, cargo, pipx, OrbStack) |
| `.bash_profile` `.profile` | bash fallback (conda init, cargo) |
| `ghostty/config` | Ghostty config (theme, font, shaders, keybinds) |
| `ghostty/shaders/` | Community GLSL shaders |
| `fonts/` | Miracode, Monocraft, Symbols Nerd Font |

## Quick install

```bash
git clone https://github.com/EndlessHoper/config.git
cd config
bash install.sh
exec zsh        # or just open a fresh Ghostty window
```

## What the installer does

1. **Homebrew** (installs if missing)
2. **Brew tools** — `starship`, `lsd`, `bat`, `fastfetch`, `go`, `python`, `pnpm`
3. **Brew casks** — `ghostty`, `orbstack`, `kitty`
4. **Runtimes via their own installers** — `rustup` (→ `~/.cargo/env`), `bun`
5. **Oh My Zsh** + custom plugins (`zsh-autosuggestions`, `zsh-syntax-highlighting`)
   — installed *before* the dotfiles so it can't clobber `.zshrc`
6. **Dotfiles** copied into `$HOME`
7. **Fonts** → `~/Library/Fonts`
8. **Ghostty** config → `~/Library/Application Support/com.mitchellh.ghostty/`,
   shaders → `~/.config/ghostty/shaders`

Everything keys off `$HOME`, so it works regardless of username. Apple Silicon
assumed (paths use `/opt/homebrew`); on Intel, change those to `/usr/local`.

## Not installed automatically (add if you use them)

- `anaconda` (the `.bash_profile` conda block degrades gracefully if absent)
- `antigravity`, `amp`, `opencode` — PATH entries are harmless if the dirs don't exist
- Any private auth tokens / API keys — keep these in a gitignored `~/.secrets`
  that you `source`, never in `.zshrc`

## Theme

Ghostty's `Catppuccin Frappe` is a **built-in** theme — nothing to install.
Browse the rest with `ghostty +list-themes`.
