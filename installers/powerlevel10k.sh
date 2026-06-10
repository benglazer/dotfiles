#!/bin/bash
set -euo pipefail
IFS=$'\n\t'

# Install the powerlevel10k zsh theme, sourced by zsh/.zshrc when present.
# No Nerd Font required: the prompt is configured for ASCII mode (~/.p10k.zsh).

if [[ "$OSTYPE" == "linux-gnu"* ]]; then
    # No apt package; install from the official repo
    P10K_DIR="${HOME}/.local/share/powerlevel10k"
    if [ -d "$P10K_DIR" ]; then
        git -C "$P10K_DIR" pull --ff-only
    else
        git clone --depth=1 https://github.com/romkatv/powerlevel10k.git "$P10K_DIR"
    fi
elif [[ "$OSTYPE" == "darwin"* ]]; then
    brew install powerlevel10k
else
    echo "Cannot install powerlevel10k: Unsupported OS."
    exit 1
fi
