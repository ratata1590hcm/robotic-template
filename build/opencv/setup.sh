#!/bin/bash
set -eux
export DEBIAN_FRONTEND=noninteractive
trap 'rm -rf /workspace/**' EXIT
if [[ $EUID -ne 0 ]]; then
   exec sudo -E /bin/bash "$0" "$@"
fi

apt-get update && apt-get install -y --no-install-recommends \
    libgtk2.0-dev pkg-config libavcodec-dev libavformat-dev libswscale-dev

pip3 install --break-system-packages \
    --ignore-installed numpy \
    --upgrade \
    -r requirements.txt
rm requirements.txt

echo "cleanup"
apt-get -y autoclean
apt-get -y autoremove
rm -rf /var/lib/apt/lists/* /var/cache/apt/archives/ /workspace/*