#!/bin/bash
set -e

# Install p7zip if not already installed
if ! pacman -Qi p7zip &>/dev/null; then
    echo "Installing p7zip..."
    sudo pacman -S --noconfirm p7zip
else
    echo "p7zip is already installed."
fi

echo "7-Zip installation complete! 🎉"
