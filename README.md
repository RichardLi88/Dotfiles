# Config files

## Prerequisites

- git installed
- stow installed

## Commands

General command: `stow -t <directory> <foldername>`

## Current Profiles:

#### Laptop

- stow -t ~ bash starship kitty nvim ideavimrc fastfetch
- sudo stow -t /etc/ keyd

#### other

To load my current GNOME extensions config
`dconf load /org/gnome/shell/extensions/ < gnome-extensions.txt`
