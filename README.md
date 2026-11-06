# Dotfiles

## Setup

Clone this repository once, then run the master script for your platform as your
normal user (not with `sudo`). Internet access is required. On Arch Linux,
install Git first with `sudo pacman -Syu --needed git`. On macOS, install
[Homebrew](https://brew.sh) first and follow its shell setup instructions; install
Apple's Command Line Tools with `xcode-select --install` if Git is unavailable.

```sh
git clone https://github.com/RichardLi88/Dotfiles.git ~/extra/dotfiles
cd ~/extra/dotfiles
```

### Arch Linux

```sh
bash master-installscript-linux.sh --dry-run
bash master-installscript-linux.sh
```

### macOS

```sh
bash master-installscript-macos.sh --dry-run
bash master-installscript-macos.sh
```

Both masters call the application scripts in `installscripts/`. Edit their `apps`
arrays to choose applications. Each application script installs its packages and
links its configs; supporting packages are grouped with the app that needs them.
`common.sh` shares package installation, backups, and Stow operations. The Linux
master still requires Arch Linux and uses pacman/paru; the macOS master uses
Homebrew. The former `master-installscript.sh` has been replaced by these two
entry points.

Dry runs print commands and config destinations without installing or changing
files; they can preview either platform from either OS. They do not check package
availability. Installers use the checkout you run them from and do not pull Git
updates automatically. Run `git pull --ff-only` yourself before setup if needed.

Existing destination files are moved beside the originals with a
`.before-dotfiles.TIMESTAMP.PID` suffix before linking. Both platforms install
Oh My Zsh and the two plugins referenced by `.zshrc`.

To run one application installer after the platform bootstrap has completed:

```sh
bash installscripts/install-nvim.sh
```

To restore only the files from an existing checkout, run
`stow --no-folding -t "$HOME" <package>` from this directory. Stow stops on
conflicts; preserve or move existing files first. The `vscode/` directory uses
explicit file links on macOS rather than Stow because its files are stored flat.

### macOS scope

Only these config families are restored: `nvim` (Neovim), `bash`, `starship`,
`ideavimrc`, `vscode`, `vscodevimrc`, `yazi`, and `zsh`.

- Installs Neovim, Bash, Starship, VS Code, Yazi, Zsh, and their supporting CLI
  tools and fonts. IdeaVim's config is linked without installing IntelliJ.
- Links VS Code settings and keybindings into
  `~/Library/Application Support/Code/User/`. The shared VSCodeVim config is
  linked to `~/.vscodevimrc`.
- Links Bash configs and `~/.bash_profile` to load `.bashrc` in login terminals;
  an existing profile is backed up first. Optional ble.sh is loaded only if
  already installed. Homebrew Bash is installed, but the login shell is not changed.
- Desktop configs such as Hyprland, Waybar, GTK, and Linux MIME associations are
  excluded. Select a Nerd Font in your terminal for Starship icons.

## Linux software

The following are package names passed to `pacman`. This includes applications, command-line tools, fonts, and their explicitly requested support packages.

| Purpose | Packages |
| --- | --- |
| Bootstrap | `git`, `base-devel`, `stow`, `curl`, `unzip`, `zip`, `7zip` |
| Shell and terminal | `bash`, `zsh`, `starship`, `kitty`, `fastfetch`, `cava` |
| Development | `neovim`, `ripgrep`, `fd`, `tree-sitter-cli`, `nodejs`, `npm`, `python`, `python-pip`, `jdk-openjdk`, `ruff` |
| File tools | `yazi`, `ffmpeg`, `jq`, `poppler`, `fzf`, `zoxide`, `resvg`, `imagemagick` |
| Hyprland desktop | `hyprland`, `hyprpaper`, `hypridle`, `hyprlock`, `waybar`, `wofi`, `dunst`, `uwsm`, `xdg-desktop-portal-hyprland` |
| Screenshots and controls | `grim`, `slurp`, `wl-clipboard`, `swappy`, `brightnessctl`, `playerctl` |
| Audio | `pipewire`, `pipewire-pulse`, `wireplumber`, `pavucontrol` |
| Files and input | `thunar`, `thunar-archive-plugin`, `thunar-volman`, `exo`, `gwenview`, `keyd` |
| Desktop applications | `code`, `intellij-idea-community-edition`, `libreoffice-fresh`, `mpv`, `obs-studio` |
| CLI applications | `github-cli`, `glab`, `htop` |
| Fonts | `ttf-firacode-nerd`, `ttf-jetbrains-mono`, `ttf-cascadia-code-nerd`, `noto-fonts-emoji` |

The script also builds `paru` if needed and uses it to install the AUR packages `google-chrome`, `cursor-ide-bin`, and `catppuccin-gtk-theme-mocha`. It clones Oh My Zsh plus the `zsh-autosuggestions` and `zsh-syntax-highlighting` plugins. It does not install VS Code, Code OSS, or Cursor extensions; install at least VSCodeVim and Catppuccin to use the captured editor settings.

## Linux config files linked by Stow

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

Other files in this repository, including `keyd/default.conf`, `gnome-extensions.txt`, the Obsidian vault settings, and other Windows-specific configs, are not linked by either master script. Login tokens, browser profiles, caches, and app sessions are not stored here.

## Manual steps

- On Linux, review `keyd/default.conf`, then install it with `sudo install -Dm644 keyd/default.conf /etc/keyd/default.conf` from the repository and enable the `keyd` service if desired.
- Set Zsh as the login shell with `chsh -s "$(command -v zsh)"` if desired.
  On macOS, using the built-in `/bin/zsh` avoids needing to add a Homebrew shell
  to `/etc/shells`; the installed `.zshrc` works with it.
- Authenticate GitHub CLI and other applications on the new machine. Do not commit `~/.config/gh/hosts.yml` or browser and app session data.
- Restore OBS scenes and profiles and JetBrains IDE settings separately if you use them; their current files include machine paths and application state.
- The checked-in Obsidian settings were stored for an `Obsidian` vault, while the current machine uses other vault paths. Restore the actual vault and its `.obsidian` directory separately if needed.
- On Linux, GNOME extension settings can be loaded with `dconf load /org/gnome/shell/extensions/ < gnome-extensions.txt` if using GNOME.

## Verification

Run `python3 tests/test_installers.py` to exercise both master scripts with mocked
package managers and Git, real Stow, and temporary home directories. This requires
Python 3 and Stow and does not install software or change your real home directory.
