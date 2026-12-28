#!/bin/bash

apt-get update

# regular software, esp. one that I have bindings for:
PKGS=(
    ascii
    curl
    direnv
    docker.io
    docker-compose
    flac
    fontconfig
    gnome-tweaks
    jq
    make
    libfuse2 # needed to run AppImage binaries
    libglib2.0-bin  # for gsettings in prepare.sh
    ncal
    numlockx
    p7zip-full
    parcellite
    python3
    python-is-python3
    scrot
    silversearcher-ag
    tmux
    tree
    units
    unzip # needed for prepare.sh
    wget
    xclip

    # GUI things:
    gimp
    vim-gtk3
)

apt-get --yes install ${PKGS[@]}

SNAPS=(
    bw     # Bitwarden cli
)
snap install ${SNAPS[@]}

# Let my user use docker without sudo:
usermod -aG docker $USER

# Let my user access serial without sudo:
usermod -aG dialout $USER

if ! command -v jump &> /dev/null
then
    echo "jump not found, installing..."
    wget -O /tmp/jump_0.30.1_amd64.deb https://github.com/gsamokovarov/jump/releases/download/v0.30.1/jump_0.30.1_amd64.deb
    dpkg -i /tmp/jump_0.30.1_amd64.deb
fi
