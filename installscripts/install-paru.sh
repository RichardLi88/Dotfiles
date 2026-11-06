#!/usr/bin/env bash
source "$(dirname "${BASH_SOURCE[0]}")/common.sh"

if ! command -v paru >/dev/null; then
  if [[ $DRY_RUN == 1 ]]; then
    echo 'Would build and install paru from https://aur.archlinux.org/paru.git'
  else
    build_dir=$(mktemp -d)
    trap 'rm -rf "$build_dir"' EXIT
    git clone https://aur.archlinux.org/paru.git "$build_dir/paru"
    (cd "$build_dir/paru" && makepkg -si --noconfirm)
  fi
fi
