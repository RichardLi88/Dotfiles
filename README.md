# Dotfiles

## Restore on Arch Linux

Install Git, then run:

```sh
git clone https://github.com/RichardLi88/Dotfiles.git ~/extra/dotfiles
bash ~/extra/dotfiles/master-installscript.sh --dry-run
bash ~/extra/dotfiles/master-installscript.sh
```

The script updates the Git checkout, installs the applications used by these configs, and links individual files with Stow. Existing destination files are moved beside the originals with a `.before-dotfiles.TIMESTAMP` suffix before linking. It installs Oh My Zsh and the two plugins referenced by `.zshrc`. The older `installscripts/` files are not called by the master script.

To restore only the files from an existing checkout, run `stow --no-folding -t "$HOME" <package>` from this directory. Stow will stop on conflicts; preserve or move existing files first.

## Newly captured settings

- `code-oss` and `cursor`: user settings and keybindings only. The shared Vim file is in `vscodevimrc`.
- `gtk-3.0`, `gtk-4.0`, `mimeapps`: appearance and default applications.
- `gh`, `glab`, `ruff`, `htop`: CLI preferences, aliases, Ruff rules, and htop layout. Login credentials are excluded.
- `wallpaper`: the image used by Hyprpaper.

The script also links the existing shell, editor, terminal, Hyprland, Waybar, Wofi, Swappy, Cava, and Yazi packages. Editor extensions are not included; install at least VSCodeVim and Catppuccin for the captured Code OSS and Cursor settings.

## Manual steps

- Review `keyd/default.conf`, then install it with `sudo install -Dm644 keyd/default.conf /etc/keyd/default.conf` from the repository and enable the `keyd` service if desired.
- Set Zsh as the login shell with `chsh -s "$(command -v zsh)"` if desired.
- Authenticate GitHub CLI and other applications on the new machine. Do not commit `~/.config/gh/hosts.yml` or browser and app session data.
- Restore OBS scenes and profiles and JetBrains IDE settings separately if you use them; their current files include machine paths and application state.
- The checked-in Obsidian settings were stored for an `Obsidian` vault, while the current machine uses other vault paths. Restore the actual vault and its `.obsidian` directory separately if needed.
- GNOME extension settings can be loaded with `dconf load /org/gnome/shell/extensions/ < gnome-extensions.txt` if using GNOME.
