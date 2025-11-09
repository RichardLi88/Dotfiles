#!/bin/bash

set -e

# -----------------------
# Variables
# -----------------------
DOTFILES_REPO="https://github.com/RichardLi88/Dotfiles.git"
DOTFILES_DIR="$HOME/extra/dotfiles"
WAYBAR_DIR="$DOTFILES_DIR/waybar"
UWMS_STARTUP_DIR="$HOME/.config/uwsm/startup"

# List of dependencies for Waybar
DEPENDENCIES=(
    gtkmm3
    jsoncpp
    libsigc++
    fmt
    wayland
    chrono-date
    spdlog
    gtk3
    gobject-introspection
    libgirepository
    libpulse
    libnl
    libappindicator-gtk3
    libdbusmenu-gtk3
    libmpdclient
    sndio
    libevdev
    libxkbcommon
    upower
    meson
    cmake
    scdoc
    wayland-protocols
    glib2-devel
)

# Additional tools
TOOLS=(
    waybar
    pavucontrol
    brightnessctl
    stow
    uwsm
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

# Install all dependencies
for pkg in "${DEPENDENCIES[@]}" "${TOOLS[@]}"; do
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
# Apply Waybar config with stow
# -----------------------
if [ -d "$WAYBAR_DIR" ]; then
    echo "Applying Waybar configuration with stow..."
    cd "$DOTFILES_DIR"
    stow -t ~ waybar
else
    echo "No 'waybar' directory found in dotfiles. You can create one with your config and styles."
fi

# -----------------------
# Setup Waybar to start with uwsm
# -----------------------
mkdir -p "$UWMS_STARTUP_DIR"

STARTUP_FILE="$UWMS_STARTUP_DIR/waybar.sh"

if [ ! -f "$STARTUP_FILE" ]; then
    echo "Creating uwsm startup entry for Waybar..."
    cat <<EOL >"$STARTUP_FILE"
#!/bin/bash
waybar &
EOL
    chmod +x "$STARTUP_FILE"
else
    echo "uwsm startup entry for Waybar already exists."
fi

echo "Waybar setup complete! It will start automatically with uwsm."
