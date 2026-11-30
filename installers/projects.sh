#!/usr/bin/env bash
# Clone all benglazer repos into the current directory.
# Existing directories are skipped; failures are reported at the end.

set -uo pipefail

REPOS=(
  "agentidor            git@github.com:benglazer/agentidor.git"
  "benglazer.github.io  git@github.com:benglazer/benglazer.github.io.git"
  "dotfiles             git@github.com:benglazer/dotfiles.git"
  "makli                git@github.com:benglazer/makli.git"
  "mexikids             git@github.com:benglazer/mexikids.git"
  "mork                 ssh://git@git.glazers:2222/ben/mork.git"
  "orginal              git@github.com:benglazer/orginal.git"
  "spellerbee           ssh://git@git.glazers:2222/ben/spellerbee.git"
  "statusup-tmux        git@github.com:benglazer/tmux-orchestrator-docker.git"
  "utils-mcp            git@github.com:benglazer/utils-mcp.git"
  "wayword              git@github.com:benglazer/wayword.git"
  "ww2                  git@github.com:benglazer/ww2.git"
)

skipped=()
failed=()
cloned=()

for entry in "${REPOS[@]}"; do
  read -r dir url <<<"$entry"

  if [[ -e "$dir" ]]; then
    echo "==> skipping $dir (already exists)"
    skipped+=("$dir")
    continue
  fi

  echo "==> cloning $dir from $url"
  if git clone "$url" "$dir"; then
    cloned+=("$dir")
  else
    echo "!!! failed to clone $dir" >&2
    failed+=("$dir")
  fi
done

echo
echo "cloned:  ${#cloned[@]} ${cloned[*]:-}"
echo "skipped: ${#skipped[@]} ${skipped[*]:-}"
echo "failed:  ${#failed[@]} ${failed[*]:-}"

[[ ${#failed[@]} -eq 0 ]]
