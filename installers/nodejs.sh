#!/bin/bash
set -euo pipefail
IFS=$'\n\t'

export NVM_DIR="${HOME}/.nvm"

LATEST_NVM=$(curl -s https://api.github.com/repos/nvm-sh/nvm/releases/latest | sed -n 's/.*"tag_name": *"\(v[^"]*\)".*/\1/p')
if [ -z "$LATEST_NVM" ]; then
    echo "Could not determine the latest nvm version (GitHub API unreachable or rate-limited)."
    exit 1
fi

# Install nvm
curl -o- "https://raw.githubusercontent.com/nvm-sh/nvm/${LATEST_NVM}/install.sh" | bash

# Activate nvm in this script's environment
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"

# Check if node is installed, if not install the latest LTS Node.js version as default
if ! command -v node &> /dev/null; then
    nvm install --lts --default
else
    echo "Node.js is already installed. Current version: $(node -v)"
fi
