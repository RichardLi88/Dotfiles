#!/usr/bin/env bash
set -euo pipefail

# Install Yazi and other utilities on Arch Linux

PACKAGES=(
    yazi
    ffmpeg
    p7zip
    jq
    poppler
    fd
    ripgrep
    fzf
    zoxide
    resvg
    imagemagick
)

echo "Installing packages: ${PACKAGES[*]}"
sudo pacman -S --noconfirm "${PACKAGES[@]}"

echo "Installation complete!"
