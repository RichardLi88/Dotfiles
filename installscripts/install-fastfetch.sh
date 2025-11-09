#!/bin/bash

set -e

DOTFILES_DIR="$HOME/extra/dotfiles"
FASTFETCH_DIR="$DOTFILES_DIR/fastfetch"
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
# Install Fastfetch if missing
# -----------------------
if ! pacman -Qi fastfetch &>/dev/null; then
    echo "Installing Fastfetch..."
    sudo pacman -S --noconfirm fastfetch
else
    echo "Fastfetch already installed."
fi

# -----------------------
# Apply Fastfetch configuration via stow
# -----------------------
if [ -d "$FASTFETCH_DIR" ]; then
    echo "Applying Fastfetch configuration with stow..."
    cd "$DOTFILES_DIR"

    # Re-stow if already applied (idempotent)
    stow -R -t ~ fastfetch

    echo "Fastfetch configuration applied successfully!"
else
    echo "No 'fastfetch' directory found in dotfiles. Skipping configuration."
fi

echo "Fastfetch installation complete! 🎉"
