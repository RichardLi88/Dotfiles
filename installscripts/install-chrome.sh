#!/bin/bash

set -e

# -----------------------
# Check for paru (AUR helper)
# -----------------------
if ! command -v paru &>/dev/null; then
    echo "paru not found. Installing paru..."
    sudo pacman -S --noconfirm --needed git base-devel
    git clone https://aur.archlinux.org/paru.git /tmp/paru
    cd /tmp/paru
    makepkg -si --noconfirm
    cd ~
    rm -rf /tmp/paru
else
    echo "paru already installed."
fi

# -----------------------
# Install Google Chrome
# -----------------------
if ! pacman -Qi google-chrome &>/dev/null; then
    echo "Installing Google Chrome via AUR..."
    paru -S --noconfirm google-chrome
else
    echo "Google Chrome already installed."
fi

echo "Google Chrome installation complete! 🎉"
