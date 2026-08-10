# dotfiles-arch

Simple Arch Linux dotfiles repository for my personal setup.

## Credits

Parts of this setup, especially the Waybar layout, wallpaper direction, and Wlogout styling, were derived from:

- `https://github.com/Zilero232/arch-install-kit`

That repository may also contain additional setup details and useful context for this overall desktop style.

## How This Repo Works

Everything inside `dotfiles/` mirrors the structure of `$HOME`.

Examples:

- `dotfiles/.config/kitty` -> `~/.config/kitty`
- `dotfiles/.config/hypr` -> `~/.config/hypr`
- `dotfiles/.zshrc` -> `~/.zshrc`
- `dotfiles/.local/bin/ports54` -> `~/.local/bin/ports54`
- `dotfiles/bin/power_menu.sh` -> `~/bin/power_menu.sh`

This repository does not automate installation. Copy the files you want manually and install the required applications yourself.

## Repository Contents

This repo currently includes configuration and assets for:

- Hyprland
- Hyprpaper
- Wallpaper assets under `~/Images/wallpaper`
- Waybar
- Wlogout
- Kitty
- Ranger
- Cava
- Fastfetch
- Flameshot
- Vicinae
- Zsh
- Starship prompt configuration
- Personal scripts in `~/bin` and `~/.local/bin`

## Required Applications

### Window Manager
- `hyprland` - Wayland compositor and window manager
- `hyprpaper` - wallpaper daemon used by the Hyprland setup
- `xdg-desktop-portal-hyprland` - screen sharing and portal integration for Hyprland sessions

### Status Bar
- `waybar` - top bar used by the desktop layout
- `wlogout` - logout and power menu UI
- `cava` - terminal audio visualizer used by the custom Waybar module

### Terminal
- `kitty` - main terminal emulator
- `fastfetch` - shell startup system summary

### File Managers
- `ranger` - CLI file manager
- `nautilus` - GUI file manager referenced by the Hyprland config

### Shell
- `zsh` - main shell
- `starship` - shell prompt, including custom clickable GitHub branch and PR context
- `fzf` - fuzzy finder used by shell functions
- `zoxide` - smart directory jumping used by shell functions
- `git` - used by shell helpers and Vicinae GitHub scripts
- `gh` - GitHub CLI used by the Starship PR helper
- `eza` - replacement for `ls` used by shell aliases
- `bat` - pager and previewer used by shell aliases and `MANPAGER`

### Zsh Plugins
- `zsh-autosuggestions` - inline command suggestions
- `zsh-history-substring-search` - history search bindings
- `zsh-syntax-highlighting` - syntax highlighting for interactive shell usage

### Fonts
- `JetBrainsMono Nerd Font` - terminal font configured in Kitty
- `Nerd Fonts symbols` - required for Waybar, Fastfetch, and terminal icons to render correctly

### Audio / Brightness / Notifications
- `pipewire` or `pulseaudio` - audio backend
- `pamixer` - volume control from Waybar
- `pavucontrol` - audio mixer opened from Waybar
- `brightnessctl` - brightness control from Waybar
- `playerctl` - media controls used by the Cava module
- `swaync` - notification center used by the Waybar notification module

### Network / System Utilities
- `networkmanager` - network backend expected by the desktop workflow
- `nmtui` - terminal UI opened from the network module
- `jq` - JSON parsing used by several scripts
- `curl` - HTTP requests used by weather and Vicinae scripts
- `python3` - helper runtime used by Vicinae scripts
- `lsof` - process and port inspection used by shell helpers
- `dbus` - desktop session integration
- `qt6ct` - Qt theme integration referenced by Hyprland

### Screenshot / Desktop Tools
- `flameshot` - screenshot tool
- `grim` - Wayland screenshot capture
- `slurp` - region selection for screenshots
- `satty` - screenshot annotation workflow
- `wofi` - app launcher
- `gnome-text-editor` - text editor referenced by a keybinding
- `gnome-calendar` - calendar app opened from Waybar
- `discord` - autostarted by Hyprland
- `brave-browser` - referenced by Hyprland and Vicinae scripts

### Monitoring / Utilities
- `neohtop` - system monitor opened from Waybar CPU and memory modules
- `lazydocker` - shell alias target
- `docker` - used by the `port54` shell helper
- `xdotool` - required by `bin/anti_afk.sh`
- `reflector` - required by `bin/update_mirrors.sh`
- `brightnessctl` - also used by `bin/lid-headless-mode` to turn off the keyboard backlight when the lid closes

### Optional Tools
- `vicinae` - launcher/command palette used by `vicinae server` and custom scripts
- `bun` - optional runtime referenced in `.zshrc`
- `nvm` - optional Node.js manager referenced in `.zshrc`
- `linuxbrew` - optional Homebrew environment referenced in `.zshrc`

## Notes

- Some scripts still expect you to set your own API keys or personal tokens.
- Some paths are machine-specific and may need adjustment after copying.
- Wallpaper assets are included, but you still need the related applications installed for the full desktop workflow.
- Do not commit secrets, private keys, shell history, auth files, or caches.
