# dotfiles

Personal configuration files for Hyprland (and some legacy X11) managed with [GNU Stow](https://www.gnu.org/software/stow/).

## Setup

### 1. Install dependencies

Choose your distro:

<details>
<summary><b>Arch Linux</b></summary>

```bash
# Hyprland & core
sudo pacman -S hyprland hyprpaper hyprlock hypridle uwsm xdg-desktop-portal-hyprland

# Status bar & notifications
sudo pacman -S waybar swaync wofi cliphist

# Utilities
sudo pacman -S jq slurp grim hyprshot wl-clipboard playerctl brightnessctl xdg-utils tesseract tesseract-data-eng network-manager-applet polkit-gnome

# Apps & tools
sudo pacman -S kitty nautilus btop impala bluetui wiremix stow zsh git curl wget tmux neovim fastfetch dunst rofi tofi picom starship
```
</details>

<details>
<summary><b>Debian / Ubuntu</b></summary>

```bash
# Hyprland is not in official repos — build from source or use a community PPA.
# See: https://hyprland.org/ or use the hyprland-nvidia/hyprland PPA.

# Utilities
sudo apt install stow zsh git curl wget tmux neovim fastfetch dunst rofi picom kitty playerctl brightnessctl xdg-utils wl-clipboard network-manager-gnome policykit-1-gnome

# Wayland tools
sudo apt install waybar wofi swaync grim slurp jq

# Install Oh My Zsh after ZSH is installed
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
```
</details>

<details>
<summary><b>Fedora</b></summary>

```bash
# Hyprland
sudo dnf install hyprland hyprpaper hyprlock hypridle xdg-desktop-portal-hyprland

# Status bar & notifications
sudo dnf install waybar swaync wofi cliphist

# Utilities
sudo dnf install jq slurp grim hyprshot wl-clipboard playerctl brightnessctl xdg-utils tesseract network-manager-applet polkit-gnome

# Apps & tools
sudo dnf install kitty nautilus btop stow zsh git curl wget tmux neovim fastfetch dunst rofi picom starship
```
</details>

### 2. Clone and run

```bash
git clone git@github.com:sfar0/dotfiles.git ~/dotfiles
cd ~/dotfiles
./setup.sh
```

`setup.sh` stows all configs except `zsh`. No package installation — install those first (see above).

For ZSH only (stows `zsh/.zshrc`, installs Oh My Zsh and plugins):

```bash
./setup-zsh.sh
```

## Stack

Everything that comes with this setup:

### Compositor & Display

| Tool | Config | Description |
|------|--------|-------------|
| `hyprland` | `hypr/` | Wayland compositor (primary) |
| `hyprpaper` | — | Wallpaper daemon |
| `hyprlock` | — | Screen locker |
| `hypridle` | — | Idle management daemon |
| `uwsm` | — | Wayland session manager |
| `xdg-desktop-portal-hyprland` | — | Desktop portal (screenshare, etc.) |
| `i3` | `i3/` | X11 window manager (legacy) |
| `picom` | `picom/` | X11 compositor (legacy) |

### Status Bar & Notifications

| Tool | Config | Description |
|------|--------|-------------|
| `waybar` | `waybar/` | Wayland status bar |
| `swaync` | — | Notification daemon (Wayland) |
| `dunst` | `dunst/` | Notification daemon (X11) |
| `polybar` | `polybar/` | X11 status bar (legacy) |

### Launchers & Menus

| Tool | Config | Description |
|------|--------|-------------|
| `rofi` | `rofi/` | App launcher & window switcher (X11) |
| `wofi` | `wofi/` | App launcher (Wayland) |
| `tofi` | `tofi/` | Minimal app launcher (Wayland) |

### Terminal & Editor

| Tool | Config | Description |
|------|--------|-------------|
| `kitty` | `kitty/` | GPU-accelerated terminal emulator |
| `nvim` | `nvim/` | Modal text editor (built-in `vim.pack`) |
| `tmux` | `tmux/` | Terminal multiplexer (TPM) |
| `vscode` | `vscode/` | Code editor profiles |

### Browser

| Tool | Config | Description |
|------|--------|-------------|
| `waterfox` | `waterfox/` | User preferences (`user.js`), handlers and container identities |

### Shell & Prompt

| Tool | Config | Description |
|------|--------|-------------|
| `zsh` | `zsh/` | Shell with Oh My Zsh |
| `starship` | `starship/` | Cross-shell prompt |
| `fastfetch` | `fastfetch/` | System info fetch |

### TUI Applications

| Tool | Description |
|------|-------------|
| `btop` | System resource monitor |
| `impala` | WiFi management TUI |
| `bluetui` | Bluetooth management TUI |
| `wiremix` | Network interface management TUI |
| `nautilus` | File manager (GUI, not TUI) |

### Utilities

| Tool | Description |
|------|-------------|
| `slurp` | Select region on screen (screenshots) |
| `grim` | Screenshot tool |
| `hyprshot` | Hyprland screenshot utility |
| `wl-clipboard` | Wayland clipboard |
| `playerctl` | Media player controls |
| `brightnessctl` | Backlight control |
| `cliphist` | Clipboard history |
| `jq` | JSON processor |
| `tesseract` | OCR engine |
| `network-manager-applet` | Network tray icon |
| `polkit-gnome` | Authentication agent |

### X11 (Legacy)

| Config | Description |
|--------|-------------|
| `xresources/` | X11 resource settings |
| `xsettingsd/` | X11 settings daemon |

### Extras

| Directory | Description |
|-----------|-------------|
| `gogeta/` | Wallpaper collection |
| `bins/` | Custom scripts (lock, power, media controls, etc.) |

## Usage

```bash
./setup.sh         # stow all configs except zsh
./setup-zsh.sh     # zsh-only setup (stow + Oh My Zsh + plugins)
stow <config>      # apply a single configuration
stow -D <config>   # remove a configuration
```

## Requirements

- **OS**: Linux (Arch, Debian/Ubuntu, or Fedora)
- **Display**: Wayland (Hyprland) — i3/X11 configs are legacy
- **Shell**: ZSH
- **Essentials**: `stow`, `git`, `curl`, `wget`












