#!/bin/bash

# -----------------------------
# 1. Install Thunar if missing
# -----------------------------
if ! command -v thunar >/dev/null 2>&1; then
    echo "Installing Thunar..."
    sudo pacman -S --noconfirm thunar thunar-archive-plugin thunar-volman
fi

# Install Catppuccin GTK theme and icons if not installed
if ! pacman -Qs catppuccin-gtk-theme-git >/dev/null; then
    paru -S --noconfirm catppuccin-gtk-theme-git
fi

if ! pacman -Qs catppuccin-gtk-icon-theme-git >/dev/null; then
    paru -S --noconfirm catppuccin-gtk-icon-theme-git
fi

# GTK 3 settings
GTK3_CONF="$HOME/.config/gtk-3.0/settings.ini"
mkdir -p "$(dirname "$GTK3_CONF")"

# Only write settings if they differ
GTK3_CONTENT="[Settings]
gtk-theme-name = Catppuccin-Mocha
gtk-icon-theme-name = Catppuccin
gtk-font-name = FiraCode 10
gtk-cursor-theme-name = Catppuccin-Cursors
gtk-cursor-theme-size = 24
"

if [ ! -f "$GTK3_CONF" ] || ! cmp -s <(echo "$GTK3_CONTENT") "$GTK3_CONF"; then
    echo "$GTK3_CONTENT" >"$GTK3_CONF"
fi

# GTK 4 settings
GTK4_CONF="$HOME/.config/gtk-4.0/settings.ini"
mkdir -p "$(dirname "$GTK4_CONF")"

GTK4_CONTENT="[Settings]
gtk-theme-name = Catppuccin-Mocha
gtk-icon-theme-name = Catppuccin
gtk-font-name = FiraCode 10
"

if [ ! -f "$GTK4_CONF" ] || ! cmp -s <(echo "$GTK4_CONTENT") "$GTK4_CONF"; then
    echo "$GTK4_CONTENT" >"$GTK4_CONF"
fi

# Reload Thunar if running
if pgrep thunar >/dev/null; then
    thunar --quit
    thunar &
fi

echo "Catppuccin theme applied idempotently to GTK3 and GTK4 apps!"
echo "Remember to change the default file explorer in hyprland.conf"
