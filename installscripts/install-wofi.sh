#!/bin/bash

set -e

# -----------------------
# Variables
# -----------------------
DOTFILES_REPO="https://github.com/RichardLi88/Dotfiles.git"
DOTFILES_DIR="$HOME/extra"
WOFI_DIR="$DOTFILES_DIR/wofi"

# Minimal dependencies for Wofi on Wayland
DEPENDENCIES=(
    wofi
    wl-clipboard
    gtk3
    gdk-pixbuf2
    libnotify
    wayland
    scdoc
    nerd-fonts-complete
    stow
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

# Install all dependencies
for pkg in "${DEPENDENCIES[@]}"; do
    install_if_missing "$pkg"
done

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
# Apply Wofi config with stow
# -----------------------
if [ -d "$WOFI_DIR" ]; then
    echo "Applying Wofi configuration with stow..."
    cd "$DOTFILES_DIR"
    stow -t ~ wofi
else
    echo "No 'wofi' directory found in dotfiles. You can create one with your config and styles."
fi

echo "Wofi setup complete! Launch it via your configured keybind."
