#!/bin/bash

set -e

# -----------------------
# LibreOffice packages
# -----------------------
DEPENDENCIES=(
    libreoffice-fresh      # Core LibreOffice
    libreoffice-fresh-gtk3 # GTK3 integration for Linux desktops
    libreoffice-fresh-lang # Optional: replace with your preferred language pack
)

# -----------------------
# Install packages if missing
# -----------------------
install_if_missing() {
    if ! pacman -Qi "$1" &>/dev/null; then
        echo "Installing $1..."
        sudo pacman -S --noconfirm "$1"
    else
        echo "$1 already installed."
    fi
}

echo "Installing LibreOffice and dependencies..."
for pkg in "${DEPENDENCIES[@]}"; do
    install_if_missing "$pkg"
done

echo "LibreOffice setup complete! 🎉"
echo "You can launch it from your application menu or by running 'libreoffice'."
