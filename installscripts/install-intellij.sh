#!/bin/bash

set -e

# -----------------------
# Variables
# -----------------------
DOTFILES_DIR="$HOME/extra/dotfiles"
IDEAVIM_DIR="$DOTFILES_DIR/ideavimrc"
DOTFILES_REPO="https://github.com/RichardLi88/Dotfiles.git"

# -----------------------
# Clone dotfiles repo if missing
# -----------------------
if [ ! -d "$DOTFILES_DIR" ]; then
    echo "Cloning dotfiles repository..."
    git clone "$DOTFILES_REPO" "$DOTFILES_DIR"
else
    echo "Dotfiles repository already cloned."
fi

# -----------------------
# Ensure paru (AUR helper) is installed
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
# Install IntelliJ IDEA Community via paru
# -----------------------
if ! pacman -Qi intellij-idea-community-edition &>/dev/null; then
    echo "Installing IntelliJ IDEA Community edition via paru..."
    paru -S --noconfirm intellij-idea-community-edition
else
    echo "IntelliJ IDEA Community edition already installed."
fi

# -----------------------
# Apply ideavimrc configuration via stow
# -----------------------
if [ -d "$IDEAVIM_DIR" ]; then
    echo "Applying ideavimrc configuration with stow..."
    cd "$DOTFILES_DIR"
    stow -R -t ~ ideavimrc
    echo "ideavimrc configuration applied successfully!"
else
    echo "No 'ideavimrc' directory found in dotfiles. Skipping configuration."
fi

echo "IntelliJ installation and ideavimrc setup complete! 🎉"
