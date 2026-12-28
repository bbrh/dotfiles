#!/bin/bash
# Install the Debian packages that the dotfiles use.
# chezmoi runs this script on the first `chezmoi apply`, and again when this file changes.

set -euo pipefail

packages=(
    # Shell: .zshrc
    zsh eza fzf nnn postgresql-client pyenv starship zoxide zsh-autosuggestions zsh-syntax-highlighting
    # .zshrc uses the en_US.UTF-8 locale
    locales
    # Git: .gitconfig and starship.toml
    gh git-lfs
    # Terminal: .tmux.conf
    tmux
    # Editor: Neovim. The plugins search with fd and ripgrep, and need a compiler and unzip.
    neovim fd-find ripgrep build-essential unzip
)

sudo apt-get update
sudo apt-get install -y "${packages[@]}"

sudo sed -i 's/^# *en_US.UTF-8 UTF-8/en_US.UTF-8 UTF-8/' /etc/locale.gen
sudo locale-gen
