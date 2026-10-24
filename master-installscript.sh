#!/usr/bin/env bash
set -euo pipefail

repo="$HOME/extra/dotfiles"
url="https://github.com/RichardLi88/Dotfiles.git"
packages=(
  git base-devel stow curl unzip zip 7zip
  zsh starship kitty fastfetch cava
  neovim ripgrep fd tree-sitter-cli nodejs npm python python-pip
  yazi ffmpeg jq poppler fzf zoxide resvg imagemagick
  hyprland hyprpaper hypridle hyprlock waybar wofi dunst
  grim slurp wl-clipboard swappy brightnessctl playerctl
  pipewire pipewire-pulse wireplumber pavucontrol uwsm xdg-desktop-portal-hyprland
  thunar thunar-archive-plugin thunar-volman exo gwenview keyd
  code intellij-idea-community-edition jdk-openjdk libreoffice-fresh
  github-cli glab ruff htop mpv obs-studio
  ttf-firacode-nerd ttf-jetbrains-mono ttf-cascadia-code-nerd noto-fonts-emoji
)
aur_packages=(google-chrome cursor-ide-bin catppuccin-gtk-theme-mocha)
stow_packages=(
  bash zsh starship kitty fastfetch cava nvim yazi hypr waybar wofi swappy
  ideavimrc clang-format vscodevimrc code-oss cursor gtk-3.0 gtk-4.0
  mimeapps gh glab ruff htop wallpaper
)

if [[ "${1:-}" == --dry-run ]]; then
  printf 'Repository: %s\nOfficial packages: %s\nAUR packages: %s\nStow packages: %s\n' \
    "$repo" "${packages[*]}" "${aur_packages[*]}" "${stow_packages[*]}"
  exit 0
fi
if [[ $# -ne 0 ]]; then
  echo "Usage: $0 [--dry-run]" >&2
  exit 2
fi
if ! command -v pacman >/dev/null; then
  echo 'This installer requires Arch Linux (pacman).' >&2
  exit 1
fi

sudo pacman -Syu --needed --noconfirm git base-devel
if [[ ! -e "$repo" ]]; then
  mkdir -p "$(dirname "$repo")"
  git clone "$url" "$repo"
elif [[ -d "$repo/.git" ]]; then
  git -C "$repo" pull --ff-only
else
  echo "$repo exists but is not a Git checkout; leaving it untouched." >&2
  exit 1
fi

sudo pacman -S --needed --noconfirm "${packages[@]}"
if ! command -v paru >/dev/null; then
  build_dir=$(mktemp -d)
  trap 'rm -rf "$build_dir"' EXIT
  git clone https://aur.archlinux.org/paru.git "$build_dir/paru"
  (cd "$build_dir/paru" && makepkg -si --noconfirm)
fi
paru -S --needed --noconfirm "${aur_packages[@]}"

if [[ ! -d "$HOME/.oh-my-zsh" ]]; then
  git clone https://github.com/ohmyzsh/ohmyzsh.git "$HOME/.oh-my-zsh"
fi
for plugin in zsh-autosuggestions zsh-syntax-highlighting; do
  if [[ ! -d "$HOME/.oh-my-zsh/custom/plugins/$plugin" ]]; then
    git clone "https://github.com/zsh-users/$plugin.git" "$HOME/.oh-my-zsh/custom/plugins/$plugin"
  fi
done

cd "$repo"
for package in "${stow_packages[@]}"; do
  while IFS= read -r -d '' source; do
    target="$HOME/${source#"$package"/}"
    if [[ ( -e "$target" || -L "$target" ) && ! "$target" -ef "$source" ]]; then
      backup="$target.before-dotfiles.$(date +%Y%m%d%H%M%S)"
      echo "Backing up $target to $backup"
      mv "$target" "$backup"
    fi
  done < <(find "$package" -type f -print0)
done
stow --no-folding -t "$HOME" "${stow_packages[@]}"

echo 'Installed applications and linked dotfiles. Review README.md for manual setup.'
