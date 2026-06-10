#!/bin/bash
set -euo pipefail
IFS=$'\n\t'

if command -v subl &> /dev/null; then
    echo "sublime-text is already installed."
    exit 0
fi

if [[ "$OSTYPE" == "linux-gnu"* ]]; then
    # via https://www.sublimetext.com/docs/linux_repositories.html

    # Add Sublime's official GPG key
    sudo apt-get update
    sudo apt-get install -y apt-transport-https ca-certificates curl
    sudo install -m 0755 -d /etc/apt/keyrings
    sudo curl -fsSL https://download.sublimetext.com/sublimehq-pub.gpg -o /etc/apt/keyrings/sublimehq-pub.asc
    sudo chmod a+r /etc/apt/keyrings/sublimehq-pub.asc

    # Add the repository to Apt sources
    echo "deb [signed-by=/etc/apt/keyrings/sublimehq-pub.asc] https://download.sublimetext.com/ apt/stable/" \
        | sudo tee /etc/apt/sources.list.d/sublime-text.list

    sudo apt-get update
    sudo apt-get install -y sublime-text
elif [[ "$OSTYPE" == "darwin"* ]]; then
    brew install sublime-text
else
    echo "Cannot install Sublime Text: Unsupported OS."
    exit 1
fi
