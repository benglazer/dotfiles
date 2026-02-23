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


## Testing in Docker

To build the Docker image:

    docker build -t dotfiles-test .

To run the Docker image:

    docker run -it --rm dotfiles-test

To run the Docker image as a login shell:

    docker run -it --rm dotfiles-test bash --login
