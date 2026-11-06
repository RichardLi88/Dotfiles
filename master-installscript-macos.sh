#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/installscripts/common.sh"
init_master Darwin "$@"

install_packages git stow curl unzip zip
apps=(starship nvim yazi bash zsh vscode ideavimrc vscodevimrc fonts)
for app in "${apps[@]}"; do
  bash "$repo/installscripts/install-$app.sh"
done

echo 'macOS setup finished. Review README.md for manual steps.'
