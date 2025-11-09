#!/bin/bash

set -e

# -----------------------
# Packages to install
# -----------------------
PACKAGES=(
    grim
    slurp
    wl-clipboard
    swappy
    stow
)

# -----------------------
# Install packages
# -----------------------
for pkg in "${PACKAGES[@]}"; do
    if ! pacman -Qi "$pkg" &>/dev/null; then
        echo "Installing $pkg..."
        sudo pacman -S --noconfirm "$pkg"
    else
        echo "$pkg is already installed."
    fi
done

echo "Grim, slurp, wl-clipboard, swappy, and stow installation complete! 🎉"

# -----------------------
# Deploy Swappy config using stow
# -----------------------
DOTFILES_DIR="$HOME/extra/dotfiles"

if [ -d "$DOTFILES_DIR" ]; then
    echo "Found dotfiles repo at $DOTFILES_DIR"
    cd "$DOTFILES_DIR"

    if [ -d "swappy" ]; then
        echo "Stowing Swappy config..."
        stow swappy
        echo "✅ Swappy config deployed with stow!"
    else
        echo "⚠️ Swappy directory not found in dotfiles repo, skipping stow."
    fi
else
    echo "⚠️ Dotfiles repo not found at $DOTFILES_DIR, skipping stow."
fi
