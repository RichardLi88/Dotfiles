#!/bin/bash

set -e

# -----------------------
# Variables
# -----------------------
DOTFILES_REPO="https://github.com/RichardLi88/Dotfiles.git"
DOTFILES_DIR="$HOME/extra"
STARSHIP_CONFIG="$HOME/.config/starship/starship.toml"
ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"

# -----------------------
# Clone dotfiles
# -----------------------
echo "Checking dotfiles repository..."
if [ ! -d "$DOTFILES_DIR" ]; then
    git clone "$DOTFILES_REPO" "$DOTFILES_DIR"
else
    echo "Dotfiles repository already cloned."
fi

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

install_if_missing zsh
install_if_missing git
install_if_missing curl
install_if_missing stow

# -----------------------
# Install Oh My Zsh
# -----------------------
if [ ! -d "$HOME/.oh-my-zsh" ]; then
    echo "Installing Oh My Zsh..."
    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
else
    echo "Oh My Zsh already installed."
fi

# -----------------------
# Zsh plugins
# -----------------------
if [ ! -d "$ZSH_CUSTOM/plugins/zsh-autosuggestions" ]; then
    echo "Installing zsh-autosuggestions..."
    git clone https://github.com/zsh-users/zsh-autosuggestions "$ZSH_CUSTOM/plugins/zsh-autosuggestions"
else
    echo "zsh-autosuggestions already installed."
fi

if [ ! -d "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting" ]; then
    echo "Installing zsh-syntax-highlighting..."
    git clone https://github.com/zsh-users/zsh-syntax-highlighting.git "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting"
else
    echo "zsh-syntax-highlighting already installed."
fi

# -----------------------
# Install Starship
# -----------------------
if ! command -v starship &>/dev/null; then
    echo "Installing Starship prompt..."
    curl -fsSL https://starship.rs/install.sh | bash -s -- -y
else
    echo "Starship already installed."
fi

# -----------------------
# Apply Starship config with stow
# -----------------------
if [ -d "$DOTFILES_DIR/starship" ]; then
    echo "Applying Starship configuration with stow..."
    cd "$DOTFILES_DIR"
    stow -t ~ starship
else
    echo "No starship directory found in dotfiles."
fi

# -----------------------
# Export STARSHIP_CONFIG
# -----------------------
if ! grep -qxF "export STARSHIP_CONFIG=\"$STARSHIP_CONFIG\"" "$HOME/.zshrc"; then
    echo "Exporting STARSHIP_CONFIG in .zshrc..."
    echo "export STARSHIP_CONFIG=\"$STARSHIP_CONFIG\"" >>"$HOME/.zshrc"
else
    echo "STARSHIP_CONFIG already exported in .zshrc."
fi

# -----------------------
# Configure .zshrc plugins
# -----------------------
if grep -q "plugins=(git)" "$HOME/.zshrc"; then
    sed -i 's/plugins=(git)/plugins=(git zsh-autosuggestions zsh-syntax-highlighting)/' "$HOME/.zshrc"
    echo "Updated .zshrc plugins."
else
    echo ".zshrc plugins already configured."
fi

# -----------------------
# Add Starship init to .zshrc
# -----------------------
if ! grep -qxF 'eval "$(starship init zsh)"' "$HOME/.zshrc"; then
    echo 'eval "$(starship init zsh)"' >>"$HOME/.zshrc"
    echo "Added Starship init to .zshrc."
else
    echo "Starship init already present in .zshrc."
fi

# -----------------------
# Change default shell to Zsh
# -----------------------
if [ "$SHELL" != "$(which zsh)" ]; then
    chsh -s "$(which zsh)"
    echo "Default shell changed to Zsh."
else
    echo "Default shell is already Zsh."
fi

echo "Setup complete! Please restart your terminal."
