#!/bin/bash
# Install the Neovim plugins with the versions in lazy-lock.json, on a new machine only.
# lazy.nvim uses the complete lock file only when LazyVim is already installed.
# Without this script, the first start of Neovim installs newer versions that do not work
# with the locked LazyVim version.

set -euo pipefail

lock="$HOME/.config/nvim/lazy-lock.json"
plugins="$HOME/.local/share/nvim/lazy"

if [ -d "$plugins/LazyVim" ]; then
    exit 0
fi

for repo in folke/lazy.nvim LazyVim/LazyVim; do
    name="${repo#*/}"
    commit="$(sed -n "s/^ *\"$name\": .*\"commit\": \"\([0-9a-f]*\)\".*/\1/p" "$lock")"
    [ -d "$plugins/$name" ] || git clone --quiet --filter=blob:none "https://github.com/$repo.git" "$plugins/$name"
    git -C "$plugins/$name" checkout --quiet "$commit"
done

# lazy.nvim can write different branch names into the lock file, so keep the original file.
saved="$(mktemp)"
cp "$lock" "$saved"
nvim --headless "+Lazy! restore" +qa
cp "$saved" "$lock"
rm "$saved"
