#!/bin/bash
set -euo pipefail  # https://gist.github.com/robin-a-meade/58d60124b88b60816e8349d1e3938615
IFS=$'\n\t'

# Bootstrap a new Ubuntu or MacOS computer. Assumes a minimalist OS
# installation as a starting point.


# Variables
REPO_URL="https://github.com/benglazer/dotfiles.git"
DOTFILES_DIR="${HOME}/.dotfiles"
DOTFILES_BACKUP="${HOME}/.dotfiles-backup"


# Ensure the script is run as a normal user, not root
if [ "$(id -u)" = "0" ]; then
   echo "This script should not be run as root. Please run it as a normal user, without sudo."
   exit 1
fi

install_dependencies() {
    # Install and update OS package managers
    if [[ "$OSTYPE" == "linux-gnu"* ]]; then
        echo "Updating apt sources."
        sudo apt-get update && sudo apt-get upgrade -y
        echo "Installing minimal dependencies."
        sudo apt-get install -y git stow
    elif [[ "$OSTYPE" == "darwin"* ]]; then
        echo "Installing homebrew."
        /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
        echo "Activating homebrew."
        # Apple Silicon installs to /opt/homebrew; Intel to /usr/local
        if [ -x /opt/homebrew/bin/brew ]; then
            eval "$(/opt/homebrew/bin/brew shellenv)"
        else
            eval "$(/usr/local/bin/brew shellenv)"
        fi
        echo "Installing minimal dependencies."
        brew install git stow
    else
        echo "Unsupported OS. Cannot continue."
        exit 1
    fi
}

clone_dotfiles_repo() {
    if [ ! -d "${DOTFILES_DIR}" ]; then
        echo "Cloning dotfiles git repo from ${REPO_URL}"
        git clone "${REPO_URL}" "${DOTFILES_DIR}"
    else
        echo "Using existing dotfiles directory."
    fi
}

backup_existing_dotfiles() {
    echo "Backing up existing dotfiles."
    cd "${DOTFILES_DIR}" || return
    for dotfile_group in "${STOW_TARGETS[@]}" ; do
        cd "${dotfile_group}" || return
        find . -type f -exec sh -c '
            if [ -f "${HOME}/$1" ] && [ ! -L "${HOME}/$1" ] ; then
                mkdir -pv "$(dirname "$2/$3/$1")"
                mv -iv "${HOME}/$1" \
                      "$2/$3/$1"
            fi' shell {} "${DOTFILES_BACKUP}" "${dotfile_group}" \;
        cd .. || return
    done
}

install_dotfiles() {
    echo "Installing dotfiles via stow."
    cd "${DOTFILES_DIR}" || return
    stow "${STOW_TARGETS[@]}"
}

install_default_packages() {
    echo "Installing default packages."
    if [[ "$OSTYPE" == "linux-gnu"* ]]; then
        xargs -a "${DOTFILES_DIR}/installers/apt-install.txt" sudo DEBIAN_FRONTEND=noninteractive apt-get install -y
    elif [[ "$OSTYPE" == "darwin"* ]]; then
        brew bundle --file="${DOTFILES_DIR}/installers/Brewfile"
    fi
}

post_install_config() {
    echo "Applying post-installation configurations."
    git config --global core.excludesfile "${HOME}/.gitignore"
    if [[ "$OSTYPE" == "darwin"* ]]; then
        git config --global credential.helper "osxkeychain"
    fi
}

main() {
    pushd . > /dev/null
    install_dependencies
    clone_dotfiles_repo

    # Dynamically determine stow targets after cloning
    STOW_TARGETS=()
    for d in "${DOTFILES_DIR}"/*/; do
        dir_name=$(basename "$d")
        if [[ "$dir_name" != "installers" && ! "$dir_name" == .* && "$dir_name" != "*" ]]; then
            STOW_TARGETS+=("$dir_name")
        fi
    done

    backup_existing_dotfiles
    install_dotfiles
    install_default_packages
    post_install_config
    popd > /dev/null || return
}

main
echo "Bootstrap complete."
echo "Run optional installers in ${DOTFILES_DIR}/installers/"
echo "Then reboot to verify everything is working as expected."
