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

To build the Docker image:

    docker build -t dotfiles-test .

To run the Docker image:

    docker run -it --rm dotfiles-test

To run the Docker image as a login shell:

    docker run -it --rm dotfiles-test bash --login
