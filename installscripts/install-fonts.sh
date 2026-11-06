#!/usr/bin/env bash
source "$(dirname "${BASH_SOURCE[0]}")/common.sh"

if [[ $DOTFILES_OS == Linux ]]; then
  install_packages ttf-firacode-nerd ttf-jetbrains-mono ttf-cascadia-code-nerd noto-fonts-emoji
else
  install_packages --cask font-fira-code-nerd-font font-jetbrains-mono font-caskaydia-cove-nerd-font
fi
