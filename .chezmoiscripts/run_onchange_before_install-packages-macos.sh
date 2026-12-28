#!/bin/bash
# Install the Homebrew packages that the dotfiles use.
# chezmoi runs this script on the first `chezmoi apply`, and again when this file changes.
# The option --no-upgrade prevents updates of packages that are already installed.

set -euo pipefail

brew=/opt/homebrew/bin/brew
if [ ! -x "$brew" ]; then
    echo "Homebrew is not installed. Install it from https://brew.sh, then run chezmoi apply again." >&2
    exit 1
fi

"$brew" bundle install --no-upgrade --file=- <<'EOF'
# Shell: .zshrc
brew "eza"
brew "fzf"
brew "libpq"
brew "nnn"
brew "nvm"
brew "pyenv"
brew "starship"
brew "zoxide"
brew "zsh-autosuggestions"
brew "zsh-syntax-highlighting"

# Git: .gitconfig and starship.toml
brew "gh"
brew "git-lfs"

# Terminal: .tmux.conf, Ghostty, and the font for Ghostty
brew "tmux"
cask "ghostty"
cask "font-jetbrains-mono-nerd-font"

# Editor: Neovim. LazyVim searches with fd and ripgrep.
brew "neovim"
brew "fd"
brew "ripgrep"

# Tools: beads (bd) and the Codex CLI
brew "beads"
cask "codex"
EOF
