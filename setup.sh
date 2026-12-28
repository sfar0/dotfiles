#!/bin/bash

set -e

echo "Setting up dotfiles..."

# Check if running as root
if [[ $EUID -eq 0 ]]; then
   echo "This script should not be run as root"
   exit 1
fi

# Stow all configs
CONFIGS=(bar bins dunst fastfetch hypr i3 kitty niri nvim nvim-neo picom polybar quickshell rofi starship tmux tofi vscode waterfox waybar wofi xresources xsettingsd zsh)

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

# ZSH setup
if ! command -v zsh &>/dev/null; then
    echo "ZSH is not installed. Install it first (see README for your distro)."
fi

if [ ! -d "$HOME/.oh-my-zsh" ]; then
    echo "Installing Oh My Zsh..."
    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
fi

echo "Installing ZSH plugins..."
ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"

[ ! -d "$ZSH_CUSTOM/plugins/zsh-autosuggestions" ] && \
    git clone https://github.com/zsh-users/zsh-autosuggestions "$ZSH_CUSTOM/plugins/zsh-autosuggestions"

[ ! -d "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting" ] && \
    git clone https://github.com/zsh-users/zsh-syntax-highlighting.git "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting"

[ ! -d "$ZSH_CUSTOM/plugins/fast-syntax-highlighting" ] && \
    git clone https://github.com/zdharma-continuum/fast-syntax-highlighting.git "$ZSH_CUSTOM/plugins/fast-syntax-highlighting"

[ ! -d "$ZSH_CUSTOM/plugins/zsh-autocomplete" ] && \
    git clone https://github.com/marlonrichert/zsh-autocomplete.git "$ZSH_CUSTOM/plugins/zsh-autocomplete"

echo ""
echo "Setup complete!"
echo "Next steps:"
echo "  1. Restart your terminal or run: source ~/.zshrc"
echo "  2. Reload Hyprland: SUPER + SHIFT + R"
