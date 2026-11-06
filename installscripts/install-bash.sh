#!/usr/bin/env bash
source "$(dirname "${BASH_SOURCE[0]}")/common.sh"

install_packages bash fzf zoxide
stow_config bash
if [[ $DOTFILES_OS == Darwin ]]; then
  link_file "$repo/bash/.bashrc" "$HOME/.bash_profile"
fi
