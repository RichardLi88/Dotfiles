#!/usr/bin/env bash
source "$(dirname "${BASH_SOURCE[0]}")/common.sh"

run paru -S --needed --noconfirm catppuccin-gtk-theme-mocha
stow_config gtk-3.0 gtk-4.0
