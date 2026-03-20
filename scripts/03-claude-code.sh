#!/usr/bin/env bash
# Installs Node.js (via NodeSource) and Claude Code CLI
set -euo pipefail

SUDO="${SUDO:-}"
NODE_MAJOR=20

# Install Node.js if not present or wrong major version
if ! command -v node &>/dev/null || [ "$(node -v | cut -d. -f1 | tr -d v)" -lt "$NODE_MAJOR" ]; then
    $SUDO mkdir -p /etc/apt/keyrings
    curl -fsSL https://deb.nodesource.com/gpgkey/nodesource-repo.gpg.key | $SUDO gpg --dearmor -o /etc/apt/keyrings/nodesource.gpg
    echo "deb [signed-by=/etc/apt/keyrings/nodesource.gpg] https://deb.nodesource.com/node_${NODE_MAJOR}.x nodistro main" | $SUDO tee /etc/apt/sources.list.d/nodesource.list >/dev/null
    $SUDO apt-get update -qq
    $SUDO apt-get install -y -qq nodejs
    echo "    Node.js installed: $(node -v)"
else
    echo "    Node.js already installed: $(node -v)"
fi

# Install Claude Code CLI
if ! command -v claude &>/dev/null; then
    $SUDO npm install -g @anthropic-ai/claude-code
    echo "    Claude Code CLI installed: $(claude --version)"
else
    echo "    Claude Code CLI already installed: $(claude --version)"
fi
