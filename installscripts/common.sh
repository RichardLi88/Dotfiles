#!/usr/bin/env bash
set -euo pipefail

repo=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
DOTFILES_OS=${DOTFILES_OS:-$(uname -s)}
DRY_RUN=${DRY_RUN:-0}

init_master() {
  local expected=$1
  shift
  if [[ $# -eq 1 && $1 == --dry-run ]]; then
    DRY_RUN=1
  elif [[ $# -ne 0 ]]; then
    echo "Usage: $0 [--dry-run]" >&2
    exit 2
  fi
  DOTFILES_OS=$expected
  export DOTFILES_OS DRY_RUN
  if [[ $DRY_RUN == 0 ]]; then
    if [[ $(uname -s) != "$expected" ]]; then
      echo "This installer requires $expected." >&2
      exit 1
    fi
    if [[ $EUID -eq 0 ]]; then
      echo 'Run as your normal user, not root.' >&2
      exit 1
    fi
    if [[ $expected == Linux ]]; then
      command -v pacman >/dev/null || { echo 'Linux setup requires Arch Linux (pacman).' >&2; exit 1; }
    else
      command -v brew >/dev/null || { echo 'Install Homebrew first: https://brew.sh' >&2; exit 1; }
    fi
  fi
}

run() {
  if [[ $DRY_RUN == 1 ]]; then
    printf 'Would run:'
    printf ' %q' "$@"
    printf '\n'
  else
    "$@"
  fi
}

install_packages() {
  case $DOTFILES_OS in
    Linux) run sudo pacman -S --needed --noconfirm "$@" ;;
    Darwin) run brew install "$@" ;;
    *) echo "Unsupported OS: $DOTFILES_OS" >&2; exit 1 ;;
  esac
}

backup_file() {
  local source=$1 target=$2 backup
  if [[ ( -e "$target" || -L "$target" ) && ! "$target" -ef "$source" ]]; then
    backup="$target.before-dotfiles.$(date +%Y%m%d%H%M%S).$$"
    while [[ -e "$backup" || -L "$backup" ]]; do backup="$backup.old"; done
    echo "Backing up $target to $backup"
    mv "$target" "$backup"
  fi
}

link_file() {
  local source=$1 target=$2
  if [[ $DRY_RUN == 1 ]]; then
    printf 'Would link: %s -> %s\n' "$target" "$source"
    return
  fi
  [[ -f "$source" ]] || { echo "Missing config: $source" >&2; return 1; }
  if [[ "$target" -ef "$source" ]]; then return; fi
  backup_file "$source" "$target"
  mkdir -p "$(dirname "$target")"
  ln -s "$source" "$target"
}

stow_config() {
  local package source target
  for package in "$@"; do
    if [[ $DRY_RUN == 0 ]]; then
      while IFS= read -r -d '' source; do
        target="$HOME/${source#"$repo/$package/"}"
        backup_file "$source" "$target"
      done < <(find "$repo/$package" -type f -print0)
    fi
    run stow --dir="$repo" --no-folding -t "$HOME" "$package"
  done
}
