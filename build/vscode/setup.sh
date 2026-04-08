#!/bin/bash
set -eux
export DEBIAN_FRONTEND=noninteractive
trap 'rm -rf /workspace/**' EXIT
if [[ $EUID -ne 0 ]]; then
   exec sudo -E /bin/bash "$0" "$@"
fi

apt-get update && apt-get install -y \
    wget \
    ca-certificates \
    apt-transport-https \
    gnupg2 \
    libgtk-3-0 \
    libnss3 \
    libxss1 \
    libasound2t64 \
    libx11-xcb1 \
    libxtst6 \
    && rm -rf /var/lib/apt/lists/*

wget -qO /tmp/code.deb "https://code.visualstudio.com/sha/download?build=stable&os=linux-deb-x64"
dpkg -i /tmp/code.deb || apt-get install -fy

su - dockremap -c "HOME=/config && code --force --install-extension ms-azuretools.vscode-containers --install-extension NVIDIA.isaacsim-vscode-edition --install-extension ms-python.python"

rm -f /tmp/code.deb
apt-get -y autoclean
apt-get -y autoremove
rm -rf /var/lib/apt/lists/* /var/cache/apt/archives/ /workspace/*