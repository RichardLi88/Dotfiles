#!/bin/bash

set -e

# -----------------------
# Variables
# -----------------------
DOTFILES_DIR="$HOME/extra/dotfiles"
HYPRIDLE_DIR="$DOTFILES_DIR/hypridle"
DOTFILES_REPO="https://github.com/RichardLi88/Dotfiles.git"
HYPRLAND_CONF="$HOME/.config/hypr/hyprland.conf"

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
# Install Hypridle and Hyprlock if missing
# -----------------------
for pkg in hypridle hyprlock; do
    if ! pacman -Qi "$pkg" &>/dev/null; then
        echo "Installing $pkg..."
        sudo pacman -S --noconfirm "$pkg"
    else
        echo "$pkg is already installed."
    fi
done

# -----------------------
# Apply Hypridle config via stow
# -----------------------
if [ -d "$HYPRIDLE_DIR" ]; then
    echo "Applying Hypridle configuration with stow..."
    cd "$DOTFILES_DIR"
    stow -R -t ~ hypridle
    echo "Hypridle configuration applied successfully!"
else
    echo "No 'hypridle' directory found in dotfiles. Skipping configuration."
fi

# -----------------------
# Ensure Hypridle autostart in hyprland.conf
# -----------------------
if [ -f "$HYPRLAND_CONF" ]; then
    if ! grep -q "exec-once *= *hypridle" "$HYPRLAND_CONF"; then
        echo "Adding 'exec-once = hypridle' to hyprland.conf..."
        echo -e "\n# Start Hypridle automatically\nexec-once = hypridle" >>"$HYPRLAND_CONF"
    else
        echo "Hypridle is already set to autostart in hyprland.conf."
    fi
else
    echo "Warning: hyprland.conf not found at $HYPRLAND_CONF. You will need to add 'exec-once = hypridle' manually."
fi

echo "Hypridle setup complete! 🎉"
