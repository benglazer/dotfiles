#!/bin/bash
set -euo pipefail
IFS=$'\n\t'

# Ensure .ssh directory exists with correct permissions
mkdir -p "${HOME}/.ssh"
chmod 700 "${HOME}/.ssh"

# Generate ed25519 key if it doesn't exist
if [ ! -f "${HOME}/.ssh/id_ed25519" ]; then
  ssh-keygen -o -a 100 -t ed25519 -f "${HOME}/.ssh/id_ed25519"
else
  echo "SSH key ed25519 already exists. Skipping."
fi

# Generate rsa key if it doesn't exist
if [ ! -f "${HOME}/.ssh/id_rsa" ]; then
  ssh-keygen -t rsa -b 4096 -o -a 100 -f "${HOME}/.ssh/id_rsa"
else
  echo "SSH key rsa already exists. Skipping."
fi
