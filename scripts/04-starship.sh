#!/usr/bin/env bash
# Installs Starship prompt
set -euo pipefail

if command -v starship &>/dev/null; then
    echo "    Starship already installed: $(starship --version | head -1)"
    exit 0
fi

curl -fsSL https://starship.rs/install.sh | sh -s -- --yes

echo "    Starship installed: $(starship --version | head -1)"
