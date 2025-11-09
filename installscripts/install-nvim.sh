#!/bin/bash

set -e

# -----------------------
# Variables
# -----------------------
DOTFILES_REPO="https://github.com/RichardLi88/Dotfiles.git"
DOTFILES_DIR="$HOME/extra"
NVIM_DIR="$DOTFILES_DIR/nvim"

# Packages required for Neovim setup
DEPENDENCIES=(
    neovim
    git
    ripgrep
    fd
    unzip
    tree-sitter
    nodejs
    npm
    python
    python-pip
    stow
)

# -----------------------
# Install packages if missing
# -----------------------
install_if_missing() {
    if ! pacman -Qi "$1" &>/dev/null; then
        echo "Installing $1..."
        sudo pacman -S --noconfirm "$1"
    else
        echo "$1 already installed."
    fi
}

echo "Installing Neovim and dependencies..."
for pkg in "${DEPENDENCIES[@]}"; do
    install_if_missing "$pkg"
done

# -----------------------
# Clone dotfiles repo if missing
# -----------------------
if [ ! -d "$DOTFILES_DIR" ]; then
    echo "Cloning dotfiles repository..."
    git clone "$DOTFILES_REPO" "$DOTFILES_DIR"
else
    echo "Dotfiles repository already cloned."
fi

# -----------------------
# Apply Neovim config with stow
# -----------------------
if [ -d "$NVIM_DIR" ]; then
    echo "Applying Neovim configuration with stow..."
    cd "$DOTFILES_DIR"
    stow -t ~ nvim
else
    echo "No 'nvim' directory found in dotfiles. Make sure your config exists in $DOTFILES_DIR/nvim"
fi

# -----------------------
# Set Neovim as default editor for Zsh
# -----------------------
ZSHRC="$HOME/.zshrc"

if ! grep -q "export EDITOR=nvim" "$ZSHRC" 2>/dev/null; then
    echo "export EDITOR=nvim" >>"$ZSHRC"
    echo "export VISUAL=nvim" >>"$ZSHRC"
    echo "Set Neovim as default editor in ~/.zshrc"
else
    echo "Neovim already set as default editor in ~/.zshrc"
fi

echo "Neovim setup complete! 🎉"
echo "Launch it with: nvim"
