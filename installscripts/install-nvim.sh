#!/usr/bin/env bash
source "$(dirname "${BASH_SOURCE[0]}")/common.sh"

if [[ $DOTFILES_OS == Linux ]]; then
  install_packages neovim ripgrep fd tree-sitter-cli nodejs npm python python-pip
else
  install_packages neovim ripgrep fd tree-sitter-cli node python
fi
stow_config nvim
