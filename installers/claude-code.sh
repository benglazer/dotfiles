#!/bin/bash
set -euo pipefail
IFS=$'\n\t'

# Via https://docs.claude.com/en/docs/claude-code/setup#native-install-recommended
curl -fsSL https://claude.ai/install.sh | bash
