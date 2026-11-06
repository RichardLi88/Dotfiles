#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/installscripts/common.sh"
init_master Linux "$@"

run sudo pacman -Syu --needed --noconfirm git base-devel stow curl unzip zip
bash "$repo/installscripts/install-paru.sh"

apps=(
  7zip starship nvim yazi bash zsh kitty fastfetch cava
  hyprland hyprpaper hypridle hyprlock waybar wofi dunst
  grim slurp wl-clipboard swappy brightnessctl playerctl
  pipewire pavucontrol uwsm xdg-desktop-portal-hyprland
  thunar gwenview keyd vscode intellij java libreoffice
  gh glab ruff htop mpv obs-studio chrome cursor gtk-theme fonts
  ideavimrc vscodevimrc desktop-configs
)
for app in "${apps[@]}"; do
  bash "$repo/installscripts/install-$app.sh"
done

echo 'Linux setup finished. Review README.md for manual steps.'
