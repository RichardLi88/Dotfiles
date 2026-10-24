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

## Software installed by the script

The following are package names passed to `pacman`. This includes applications, command-line tools, fonts, and their explicitly requested support packages.

| Purpose | Packages |
| --- | --- |
| Bootstrap | `git`, `base-devel`, `stow`, `curl`, `unzip`, `zip`, `7zip` |
| Shell and terminal | `zsh`, `starship`, `kitty`, `fastfetch`, `cava` |
| Development | `neovim`, `ripgrep`, `fd`, `tree-sitter-cli`, `nodejs`, `npm`, `python`, `python-pip`, `jdk-openjdk`, `ruff` |
| File tools | `yazi`, `ffmpeg`, `jq`, `poppler`, `fzf`, `zoxide`, `resvg`, `imagemagick` |
| Hyprland desktop | `hyprland`, `hyprpaper`, `hypridle`, `hyprlock`, `waybar`, `wofi`, `dunst`, `uwsm`, `xdg-desktop-portal-hyprland` |
| Screenshots and controls | `grim`, `slurp`, `wl-clipboard`, `swappy`, `brightnessctl`, `playerctl` |
| Audio | `pipewire`, `pipewire-pulse`, `wireplumber`, `pavucontrol` |
| Files and input | `thunar`, `thunar-archive-plugin`, `thunar-volman`, `exo`, `gwenview`, `keyd` |
| Desktop applications | `code`, `intellij-idea-community-edition`, `libreoffice-fresh`, `mpv`, `obs-studio` |
| CLI applications | `github-cli`, `glab`, `htop` |
| Fonts | `ttf-firacode-nerd`, `ttf-jetbrains-mono`, `ttf-cascadia-code-nerd`, `noto-fonts-emoji` |

The script also builds `paru` if needed and uses it to install the AUR packages `google-chrome`, `cursor-ide-bin`, and `catppuccin-gtk-theme-mocha`. It clones Oh My Zsh plus the `zsh-autosuggestions` and `zsh-syntax-highlighting` plugins. It does not install Code OSS or Cursor extensions; install at least VSCodeVim and Catppuccin to use the captured editor settings.

## Config files linked by Stow

Each row names a Stow package and the files or directories it places under your home directory. Thunar is installed, but its view state and sample custom action are not restored.

| Stow package | Files restored |
| --- | --- |
| `bash` | `~/.bashrc`, `~/.blerc` |
| `zsh` | `~/.zshrc` |
| `starship` | `~/.config/starship/starship.toml` |
| `kitty` | `~/.config/kitty/kitty.conf`, `current-theme.conf` |
| `fastfetch` | `~/.config/fastfetch/config.jsonc` |
| `cava` | `~/.config/cava/config`, `shaders/`, `themes/` |
| `nvim` | `~/.config/nvim/init.lua`, `lua/`, `lsp/`, `lazy-lock.json`, `stylua.toml` |
| `yazi` | `~/.config/yazi/yazi.toml` |
| `hypr` | `~/.config/hypr/hyprland.lua`, `custom/`, `hyprpaper.conf`, `hypridle.conf`, `hyprlock.conf`, `dunstrc` |
| `waybar` | `~/.config/waybar/config.jsonc`, `style.css`, `mocha.css` |
| `wofi` | `~/.config/wofi/config`, `style.css` |
| `swappy` | `~/.config/swappy/config` |
| `ideavimrc` | `~/.ideavimrc` |
| `clang-format` | `~/.clang-format` |
| `vscodevimrc` | `~/.vscodevimrc` |
| `code-oss` | `~/.config/Code - OSS/User/settings.json`, `keybindings.json` |
| `cursor` | `~/.config/Cursor/User/settings.json`, `keybindings.json` |
| `gtk-3.0`, `gtk-4.0` | `~/.config/gtk-3.0/settings.ini`, `~/.config/gtk-4.0/settings.ini` |
| `mimeapps` | `~/.config/mimeapps.list` |
| `gh` | `~/.config/gh/config.yml` |
| `glab` | `~/.config/glab-cli/aliases.yml` |
| `ruff` | `~/.config/ruff/pyproject.toml` |
| `htop` | `~/.config/htop/htoprc` |
| `wallpaper` | `~/extra/backgrounds/arch-background.png` |

Other files in this repository, including `keyd/default.conf`, `gnome-extensions.txt`, the Obsidian vault settings, and the Windows editor configs, are not linked by the master script. Login tokens, browser profiles, caches, and app sessions are not stored here.

## Manual steps

- Review `keyd/default.conf`, then install it with `sudo install -Dm644 keyd/default.conf /etc/keyd/default.conf` from the repository and enable the `keyd` service if desired.
- Set Zsh as the login shell with `chsh -s "$(command -v zsh)"` if desired.
- Authenticate GitHub CLI and other applications on the new machine. Do not commit `~/.config/gh/hosts.yml` or browser and app session data.
- Restore OBS scenes and profiles and JetBrains IDE settings separately if you use them; their current files include machine paths and application state.
- The checked-in Obsidian settings were stored for an `Obsidian` vault, while the current machine uses other vault paths. Restore the actual vault and its `.obsidian` directory separately if needed.
- GNOME extension settings can be loaded with `dconf load /org/gnome/shell/extensions/ < gnome-extensions.txt` if using GNOME.
