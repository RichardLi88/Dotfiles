#!/usr/bin/env bash
#
# Arch Linux Essential Setup Script
# For developers who want a clean, fast, and modern environment
#

set -e

echo "🚀 Starting Arch Linux setup..."

# ------------------------------------------------------------------------------
# 1. Update system
# ------------------------------------------------------------------------------
echo "🔄 Updating system..."
sudo pacman -Syu --noconfirm

# ------------------------------------------------------------------------------
# 2. Install core utilities
# ------------------------------------------------------------------------------
echo "📦 Installing core utilities..."
sudo pacman -S --needed --noconfirm \
    git \
    curl \
    unzip \
    zip \
    htop \
    vim \
    neovim \
    fastfetch \
    bat \
    ripgrep \
    fd \
    fzf \
    tree \
    tldr \
    zsh \
    btop \
    zoxide

# ------------------------------------------------------------------------------
# 3. Terminal & shell setup
# ------------------------------------------------------------------------------
echo "💻 Installing terminal and shell tools..."
sudo pacman -S --needed --noconfirm kitty starship

# ------------------------------------------------------------------------------
# 4. Fonts
# ------------------------------------------------------------------------------
echo "🔤 Installing fonts..."
sudo pacman -S --needed --noconfirm \
    ttf-jetbrains-mono-nerd \
    ttf-fira-code \
    noto-fonts-emoji

# ------------------------------------------------------------------------------
# 5. AUR Helper (paru)
# ------------------------------------------------------------------------------
if ! command -v paru &>/dev/null; then
    echo "🧩 Installing paru (AUR helper)..."
    git clone https://aur.archlinux.org/paru.git /tmp/paru
    (cd /tmp/paru && makepkg -si --noconfirm)
    rm -rf /tmp/paru
else
    echo "✅ paru already installed."
fi

# ------------------------------------------------------------------------------
# 6. GUI applications
# ------------------------------------------------------------------------------
echo "🪟 Installing GUI essentials..."
paru -S --needed --noconfirm \
    obsidian \
    discord \
    spotify \
    intellij-idea-community-edition \
    visual-studio-code-bin

# ------------------------------------------------------------------------------
# 7. Developer tools from AUR
# ------------------------------------------------------------------------------
echo "🛠 Installing AUR developer tools..."
paru -S --needed --noconfirm \
    lazygit \
    zsh-autosuggestions

# ------------------------------------------------------------------------------
# 8. Programming languages & managers
# ------------------------------------------------------------------------------
echo "🧰 Installing programming languages and version managers..."

# Node.js (via NVM)
if [ ! -d "$HOME/.nvm" ]; then
    echo "📦 Installing NVM (Node Version Manager)..."
    curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/master/install.sh | bash
    export NVM_DIR="$HOME/.nvm"
    [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
    nvm install --lts
else
    echo "✅ NVM already installed."
fi

# Java (via SDKMAN)
if [ ! -d "$HOME/.sdkman" ]; then
    echo "☕ Installing SDKMAN (Java and JVM tools manager)..."
    curl -s "https://get.sdkman.io" | bash
    source "$HOME/.sdkman/bin/sdkman-init.sh"
    sdk install java 21-tem
else
    echo "✅ SDKMAN already installed."
fi

# Python
sudo pacman -S --needed --noconfirm python python-pip

# ------------------------------------------------------------------------------
# 9. Shell configuration
# ------------------------------------------------------------------------------
echo "⚙️ Configuring Zsh shell..."

if [ "$SHELL" != "/bin/zsh" ]; then
    chsh -s /bin/zsh
fi

# Add Starship init to shell if not already
if ! grep -q 'eval "$(starship init zsh)"' ~/.zshrc 2>/dev/null; then
    echo 'eval "$(starship init zsh)"' >> ~/.zshrc
fi

# Add zoxide init
if ! grep -q 'eval "$(zoxide init zsh)"' ~/.zshrc 2>/dev/null; then
    echo 'eval "$(zoxide init zsh)"' >> ~/.zshrc
fi

# Add zsh-autosuggestions
if ! grep -q 'zsh-autosuggestions' ~/.zshrc 2>/dev/null; then
    echo 'source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh' >> ~/.zshrc
fi

# Add NVM and SDKMAN init
if ! grep -q 'export NVM_DIR' ~/.zshrc 2>/dev/null; then
    cat <<'EOF' >> ~/.zshrc

# NVM setup
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"

# SDKMAN setup
[[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"
EOF
fi

# ------------------------------------------------------------------------------
# 10. Cleanup
# ------------------------------------------------------------------------------
echo "🧹 Cleaning up..."
sudo pacman -Qtdq | sudo pacman -Rns --noconfirm - || true

# ------------------------------------------------------------------------------
# 11. Done
# ------------------------------------------------------------------------------
echo
echo "✅ Setup complete!"
echo "You may need to restart your terminal for NVM, SDKMAN, Starship, and zsh-autosuggestions to load."
echo "Enjoy your Arch Linux setup! 😎"
