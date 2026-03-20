#!/usr/bin/env bash
# Installs core CLI tools via apt
set -euo pipefail

SUDO="${SUDO:-}"

$SUDO apt-get update -qq

$SUDO apt-get install -y -qq \
    curl \
    wget \
    unzip \
    jq \
    fzf \
    ripgrep \
    bat \
    git \
    ca-certificates \
    gnupg

# bat is installed as 'batcat' on Ubuntu — create symlink if needed
if command -v batcat &>/dev/null && ! command -v bat &>/dev/null; then
    $SUDO ln -sf "$(which batcat)" /usr/local/bin/bat
fi

# Install eza (modern ls)
if ! command -v eza &>/dev/null; then
    $SUDO mkdir -p /etc/apt/keyrings
    wget -qO- https://raw.githubusercontent.com/eza-community/eza/main/deb.asc | $SUDO gpg --dearmor -o /etc/apt/keyrings/gierens.gpg
    echo "deb [signed-by=/etc/apt/keyrings/gierens.gpg] http://deb.gierens.de stable main" | $SUDO tee /etc/apt/sources.list.d/gierens.list >/dev/null
    $SUDO apt-get update -qq
    $SUDO apt-get install -y -qq eza
fi

# Install git-delta
if ! command -v delta &>/dev/null; then
    DELTA_VERSION="0.18.2"
    ARCH="$(dpkg --print-architecture)"
    wget -qO /tmp/git-delta.deb "https://github.com/dandavison/delta/releases/download/${DELTA_VERSION}/git-delta_${DELTA_VERSION}_${ARCH}.deb"
    $SUDO dpkg -i /tmp/git-delta.deb
    rm -f /tmp/git-delta.deb
fi

echo "    Tools installed."
