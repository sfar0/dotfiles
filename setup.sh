#!/bin/bash

set -e

echo "Setting up dotfiles..."

# Check if running as root
if [[ $EUID -eq 0 ]]; then
   echo "This script should not be run as root"
   exit 1
fi

# Stow all configs
CONFIGS=(bar bins dunst fastfetch hypr i3 kitty niri nvim nvim-neo picom polybar quickshell rofi starship tmux tofi vscode waterfox waybar wofi xresources xsettingsd)

echo "Stowing configurations..."
for dir in "${CONFIGS[@]}"; do
    if [ -d "$dir" ]; then
        stow "$dir"
        echo "  stowed $dir"
    fi
done

# Wallpapers live in ~/gogeta/wallpaper
if [ -d gogeta ]; then
    stow --target="$HOME/gogeta" gogeta
    echo "  stowed gogeta"
fi

echo ""
echo "Setup complete!"
echo "To set up ZSH (Oh My Zsh + plugins) separately, run: ./setup-zsh.sh"
echo "Next steps:"
echo "  1. Restart your terminal"
echo "  2. Reload Hyprland: SUPER + SHIFT + R"
