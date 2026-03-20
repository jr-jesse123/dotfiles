#!/usr/bin/env bash
# Installs GitHub CLI
set -euo pipefail

SUDO="${SUDO:-}"

if command -v gh &>/dev/null; then
    echo "    gh CLI already installed: $(gh --version | head -1)"
    exit 0
fi

$SUDO mkdir -p -m 755 /etc/apt/keyrings
wget -qO- https://cli.github.com/packages/githubcli-archive-keyring.gpg | $SUDO tee /etc/apt/keyrings/githubcli-archive-keyring.gpg >/dev/null
$SUDO chmod go+r /etc/apt/keyrings/githubcli-archive-keyring.gpg
echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" | $SUDO tee /etc/apt/sources.list.d/github-cli.list >/dev/null
$SUDO apt-get update -qq
$SUDO apt-get install -y -qq gh

echo "    gh CLI installed: $(gh --version | head -1)"
