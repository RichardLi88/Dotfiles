#!/bin/bash

set -e

# -----------------------
# Variables
# -----------------------
SDKMAN_DIR="$HOME/.sdkman"
ZSHRC="$HOME/.zshrc"

# -----------------------
# Install dependencies
# -----------------------
DEPENDENCIES=(
    unzip
    curl
    zip
    zsh
)

install_if_missing() {
    if ! pacman -Qi "$1" &>/dev/null; then
        echo "Installing $1..."
        sudo pacman -S --noconfirm "$1"
    else
        echo "$1 already installed."
    fi
}

echo "Installing dependencies..."
for pkg in "${DEPENDENCIES[@]}"; do
    install_if_missing "$pkg"
done

# -----------------------
# Install SDKMAN
# -----------------------
if [ ! -d "$SDKMAN_DIR" ]; then
    echo "Installing SDKMAN..."
    curl -s "https://get.sdkman.io" | bash
else
    echo "SDKMAN already installed."
fi

# -----------------------
# Configure SDKMAN for Zsh with comment
# -----------------------
if ! grep -q "sdkman-init.sh" "$ZSHRC" 2>/dev/null; then
    echo "Configuring SDKMAN in ~/.zshrc..."
    {
        echo ""
        echo "# SDKMAN - Java version manager"
        echo "export SDKMAN_DIR=\"$SDKMAN_DIR\""
        echo "[[ -s \"\$SDKMAN_DIR/bin/sdkman-init.sh\" ]] && source \"\$SDKMAN_DIR/bin/sdkman-init.sh\""
    } >>"$ZSHRC"
else
    echo "SDKMAN already configured in ~/.zshrc"
fi

# Load SDKMAN for current session
export SDKMAN_DIR="$SDKMAN_DIR"
[[ -s "$SDKMAN_DIR/bin/sdkman-init.sh" ]] && source "$SDKMAN_DIR/bin/sdkman-init.sh"

# -----------------------
# Always install latest stable Java
# -----------------------
echo "Installing latest stable Java via SDKMAN..."
sdk install java

echo "Java setup complete! 🎉"
echo "Run 'java -version' to verify installation."
