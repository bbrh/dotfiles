#!/bin/bash
# Install the Debian packages that the dotfiles use, and make zsh the login shell.
# chezmoi runs this script on the first `chezmoi apply`, and again when this file changes.

set -euo pipefail

# pyenv is not in this list. The Debian package shows an error in each bash login shell.
packages=(
    # Shell: .zshrc
    zsh eza fzf nnn postgresql-client starship zoxide zsh-autosuggestions zsh-syntax-highlighting
    # .zshrc uses the en_US.UTF-8 locale
    locales
    # Git: .gitconfig and starship.toml
    gh git-lfs
    # Terminal: .tmux.conf, and the terminal entry for Ghostty
    tmux ncurses-term
    # Editor: Neovim. The plugins search with fd and ripgrep, and need a compiler and unzip.
    neovim fd-find ripgrep build-essential unzip
)

sudo apt-get update
sudo apt-get install -y "${packages[@]}"

sudo sed -i 's/^# *en_US.UTF-8 UTF-8/en_US.UTF-8 UTF-8/' /etc/locale.gen
sudo locale-gen

# Ghostty uses the terminal name xterm-ghostty. Debian has this entry with the name ghostty.
sudo mkdir -p /etc/terminfo/x
sudo ln -sf /usr/share/terminfo/g/ghostty /etc/terminfo/x/xterm-ghostty

# With sudo, chsh does not ask for a password. Some machines have users without a password.
sudo chsh -s /usr/bin/zsh "$(id -un)"
