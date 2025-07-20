# dotfiles

Dotfiles and machine setup for Ubuntu Linux and macOS, managed with [GNU Stow](https://www.gnu.org/software/stow/).

# Installation

For the not-so-faint-of-heart:

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/benglazer/dotfiles/refs/heads/main/bootstrap.sh)"
```

## Folder structure

```
dotfiles/
├── bash/        # stow package: .bashrc, .profile, aliases, extensions
├── git/         # stow package: .gitconfig, global .gitignore
├── vim/         # stow package: .vimrc
├── zsh/         # stow package: .zshrc, .zprofile, .p10k.zsh
├── installers/  # optional per-tool installers, Brewfile, apt package list
├── bootstrap.sh # one-shot machine setup: deps, stow, default packages
├── Dockerfile*  # Ubuntu images for testing the bootstrap
├── Makefile     # build / test / lint / fmt shortcuts (see below)
└── README.md
```

Top-level directories other than `installers/` are stow packages: their contents
are symlinked into `$HOME` by `bootstrap.sh` (via `stow`).

Machine-specific shell config (tool-appended PATH entries, etc.) belongs in
`~/.profile.local`, which is sourced by `.profile` when present and is not
tracked in this repo.

## Installer scripts

Scripts in `installers/` should be safe to rerun and should use the platform's normal package manager whenever possible.

For apt-managed software, the standard behavior is install-or-upgrade: configure the official package source if needed, run `apt update`, and run `apt install -y ...` for the desired packages. This keeps first-time setup and later maintenance on the same path without introducing separate manual upgrade steps.

Avoid one-off installer scripts, manually downloaded packages, or convenience scripts when an official apt repository is available. Use those only when there is no package-manager-supported path or when a package explicitly requires it.


## Testing in Docker

Common workflows are wrapped in a `Makefile`. Run `make` (or `make help`) to
list every target.

| Command | What it does |
| --- | --- |
| `make build` | Build the test image from the local working copy |
| `make test` | Build, then verify the stow symlinks landed |
| `make run` | Open an interactive shell in the image |
| `make shell` | Open an interactive *login* shell |
| `make lint` | `shellcheck` all shell scripts (via Docker) |
| `make fmt` | Format all shell scripts in place (`shfmt -w`) |
| `make check` | `lint` + format check + `test` |
| `make clean` | Remove the built images |

`make build-remote` / `make test-remote` exercise the published `bootstrap.sh`
from `main` (via `Dockerfile-remote`, always `--no-cache`) instead of the local
copy. `lint` and `fmt` run inside throwaway containers, so they need no host
tooling.
