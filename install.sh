#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "==> Installing dotfiles from $DOTFILES_DIR"

# Determine if we need sudo
SUDO=""
if [ "$(id -u)" -ne 0 ]; then
    SUDO="sudo"
fi
export SUDO

# Run install scripts
for script in "$DOTFILES_DIR"/scripts/*.sh; do
    echo "==> Running $(basename "$script")..."
    bash "$script"
done

# Symlink dotfiles to $HOME
echo "==> Symlinking dotfiles..."

link_file() {
    local src="$1"
    local dst="$2"

    if [ -L "$dst" ]; then
        rm "$dst"
    elif [ -f "$dst" ]; then
        mv "$dst" "${dst}.bak"
        echo "    Backed up existing $dst to ${dst}.bak"
    fi

    ln -s "$src" "$dst"
    echo "    Linked $src -> $dst"
}

link_file "$DOTFILES_DIR/.bashrc" "$HOME/.bashrc"
link_file "$DOTFILES_DIR/.gitconfig" "$HOME/.gitconfig"

# Source the new bashrc
echo "==> Done! Start a new shell or run: source ~/.bashrc"
