#!/bin/bash
set -eux
export DEBIAN_FRONTEND=noninteractive
trap 'rm -rf /workspace/**' EXIT
if [[ $EUID -ne 0 ]]; then
   exec sudo -E /bin/bash "$0" "$@"
fi

apt-get update
apt-get install -y --no-install-recommends \
   ffmpeg libavcodec-extra \
   ubuntu-restricted-extras \
   make g++

# webots
wget https://github.com/cyberbotics/webots/releases/download/R2025a/webots_2025a_amd64.deb
apt-get update
apt-get install -y -f ./webots_2025a_amd64.deb
rm -rf webots_2025a_amd64.deb

echo "cleanup"
apt-get -y autoclean
apt-get -y autoremove
rm -rf /var/lib/apt/lists/* /var/cache/apt/archives/ /workspace/*
