#!/bin/bash

set -e

echo "🔧 Installing VS Code (open-source) via pacman..."

# Install VS Code
echo "Installing VS Code..."
sudo pacman -S --needed code

echo "✅ VS Code installation complete!"
echo "You can launch it with 'code'"
