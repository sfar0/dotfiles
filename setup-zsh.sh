#!/bin/bash

set -e

echo "Setting up ZSH..."

# Check if running as root
if [[ $EUID -eq 0 ]]; then
    echo "This script should not be run as root"
    exit 1
fi

for cmd in stow git curl; do
    if ! command -v "$cmd" &>/dev/null; then
        echo "$cmd is required but not installed."
        exit 1
    fi
done

if ! command -v zsh &>/dev/null; then
    echo "ZSH is not installed. Install it first (see README for your distro)."
    exit 1
fi

# Back up an existing ~/.zshrc before stowing
if [ -e "$HOME/.zshrc" ] && [ ! -L "$HOME/.zshrc" ]; then
    backup="$HOME/.zshrc.bak.$(date +%Y%m%d%H%M%S)"
    mv "$HOME/.zshrc" "$backup"
    echo "Backed up existing ~/.zshrc to $backup"
fi

echo "Stowing zsh..."
cd "$(dirname "$0")"
stow zsh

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
echo "ZSH setup complete!"
echo "Next steps:"
echo "  1. Restart your terminal or run: source ~/.zshrc"
echo "  2. If your login shell is not zsh yet: chsh -s \$(which zsh)"
