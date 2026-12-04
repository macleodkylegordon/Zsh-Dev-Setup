#!/usr/bin/env bash

set -e

echo "=== Zsh Development Environment Setup ==="

#---------------------------------------
#Root check
#---------------------------------------

if [ "$EUID" -eq 0 ]; then
    echo "ERROR: Do not run this script as root or with sudo."
    echo "Run ./setup.sh as your normal user."
    exit 1
fi

# ---------------------------------------
# Environment Check
# ---------------------------------------
# SAFETY CHECK:
# This installer is configured to run only inside WSL by default.
#
# If running on a standard Linux system, review this script first,
# then comment out the environment check below to allow execution.
#
# This check is intended to prevent the script from being run
# accidentally on an unintended Linux system.

if ! grep -qi microsoft /proc/version; then
    echo "ERROR: This environment does not appear to be WSL."
    echo "Review setup.sh and the environment check before running on standard Linux."
    exit 1
fi


# ---------------------------------------
# Install packages
# ---------------------------------------

echo "Installing packages..."

sudo apt update

sudo apt install -y \
    zsh \
    tmux \
    fzf \
    git \
    curl \
    zsh-autosuggestions \
    zsh-syntax-highlighting


# ---------------------------------------
# Install Starship
# ---------------------------------------

if ! command -v starship >/dev/null 2>&1; then
    echo "Installing Starship..."
    curl -sS https://starship.rs/install.sh | sh
else
    echo "Starship already installed."
fi


# ---------------------------------------
# Backup existing configs
# ---------------------------------------

backup_file() {
    local file="$1"

    if [ -f "$file" ]; then
        echo "Backing up $file"
        cp "$file" "${file}.bak.$(date +%Y%m%d%H%M%S)"
    fi
}

backup_file "$HOME/.zshrc"
backup_file "$HOME/.tmux.conf"
backup_file "$HOME/.config/starship.toml"


# ---------------------------------------
# Install configuration
# ---------------------------------------

echo "Installing configuration..."

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

mkdir -p "$HOME/.config"

cp "$SCRIPT_DIR/config/zshrc" "$HOME/.zshrc"
cp "$SCRIPT_DIR/config/starship.toml" "$HOME/.config/starship.toml"
cp "$SCRIPT_DIR/config/tmux.conf" "$HOME/.tmux.conf"


# ---------------------------------------
# Set Zsh as default shell
# ---------------------------------------

ZSH_PATH="$(command -v zsh)"

if [ "$SHELL" != "$ZSH_PATH" ]; then
    echo "Setting Zsh as default shell..."
    chsh -s "$ZSH_PATH"
else
    echo "Zsh is already the default shell."
fi


# ---------------------------------------
# Finish
# ---------------------------------------

echo
echo "Setup complete."
echo
echo "Close and reopen your terminal to start using Zsh."
echo
echo "Your existing configuration files were backed up with"
echo "a .bak extension."
