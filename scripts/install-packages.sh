#!/bin/bash
# Install packages from the committed manifests in ~/dotfiles.
# Run as non-root; sudo is used where needed.

set -euo pipefail

DOTFILES="${DOTFILES:-$HOME/dotfiles}"

if [ "$EUID" -eq 0 ]; then
    echo "❌ Please don't run this script as root. Use sudo only where needed."
    exit 1
fi

if [ -f /etc/arch-release ]; then
    echo "📦 Installing native Arch packages..."
    if [ -f "$DOTFILES/packages.arch" ]; then
        sudo pacman -S --needed - < "$DOTFILES/packages.arch"
    else
        echo "⚠️  $DOTFILES/packages.arch not found, skipping..."
    fi

    if [ -f "$DOTFILES/packages.arch-aur" ]; then
        if command -v paru &> /dev/null; then
            echo "📦 Installing AUR packages with paru..."
            paru -S --needed - < "$DOTFILES/packages.arch-aur"
        elif command -v yay &> /dev/null; then
            echo "📦 Installing AUR packages with yay..."
            yay -S --needed - < "$DOTFILES/packages.arch-aur"
        else
            echo "⚠️  No AUR helper found (paru/yay); skipping AUR packages."
        fi
    fi
else
    if [ -f "$DOTFILES/packages.ubuntu" ]; then
        echo "📦 Installing Ubuntu/Debian packages..."
        sudo apt update
        sudo apt install -y $(grep -v '^#' "$DOTFILES/packages.ubuntu" | grep -v '^$')
    else
        echo "⚠️  $DOTFILES/packages.ubuntu not found."
        echo "   Generate one on an Ubuntu machine with: apt-mark showmanual | sort > packages.ubuntu"
    fi
fi

echo "✅ Package installation complete!"
