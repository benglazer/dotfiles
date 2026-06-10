# README.md

# Installation

For the not-so-faint-of-heart:
```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/benglazer/dotfiles/refs/heads/main/bootstrap.sh)"
```

## Folder Structure

The repository relies on GNU `stow` to manage dotfiles. Config files are grouped by their corresponding application.

```
dotfiles/
├── bash/               # Bash-specific settings
├── git/                # Git configurations
├── installers/         # Optional sub-scripts (Node, Python, MacOS settings)
├── vim/                # Vim configurations
├── zsh/                # Zsh-specific settings
├── bootstrap.sh        # The main installation script
└── README.md
```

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
