#!/usr/bin/env bash
source "$(dirname "${BASH_SOURCE[0]}")/common.sh"

install_packages yazi ffmpeg jq poppler fzf zoxide resvg imagemagick
if [[ $DOTFILES_OS == Darwin ]]; then install_packages sevenzip; fi
stow_config yazi
