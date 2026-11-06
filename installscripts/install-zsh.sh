#!/usr/bin/env bash
source "$(dirname "${BASH_SOURCE[0]}")/common.sh"

install_packages zsh zoxide
if [[ ! -d "$HOME/.oh-my-zsh" ]]; then
  run git clone https://github.com/ohmyzsh/ohmyzsh.git "$HOME/.oh-my-zsh"
fi
for plugin in zsh-autosuggestions zsh-syntax-highlighting; do
  if [[ ! -d "$HOME/.oh-my-zsh/custom/plugins/$plugin" ]]; then
    run git clone "https://github.com/zsh-users/$plugin.git" "$HOME/.oh-my-zsh/custom/plugins/$plugin"
  fi
done
stow_config zsh
