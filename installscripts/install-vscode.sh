#!/usr/bin/env bash
source "$(dirname "${BASH_SOURCE[0]}")/common.sh"

if [[ $DOTFILES_OS == Linux ]]; then
  install_packages code
  stow_config code-oss
else
  install_packages --cask visual-studio-code
  for file in settings.json keybindings.json; do
    link_file "$repo/vscode/$file" "$HOME/Library/Application Support/Code/User/$file"
  done
fi
