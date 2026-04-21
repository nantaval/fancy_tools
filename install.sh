#!/bin/bash
set -e

REPO_URL="https://github.com/<ton_login>/fancy_tools.git"
SRC_DIR="$HOME/src/fancy_tools"

mkdir -p ~/src
mkdir -p ~/bin

cp ~/.bashrc ~/.bashrc.bak_$(date +%F_%T)

add_if_missing() {
    grep -qxF "$1" ~/.bashrc || echo "$1" >> ~/.bashrc
}

if [ ! -d "$SRC_DIR" ]; then
    cp -r "$(pwd)" "$SRC_DIR"
fi

add_if_missing "source $SRC_DIR/.aliases"
add_if_missing "source $SRC_DIR/fancy_functions.sh"
add_if_missing 'export PATH=$HOME/bin:$PATH'

echo "Installation terminée"
