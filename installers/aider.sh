#!/bin/bash
set -euo pipefail
IFS=$'\n\t'

uv tool install --force --python python3.12 aider-chat@latest
