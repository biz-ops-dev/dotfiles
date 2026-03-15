#!/usr/bin/env bash

echo "Bootstrapping system from dotfiles..."

set -euo pipefail

DOTFILES="${HOME}/dotfiles"

# Install Homebrew if missing
if ! command -v brew >/dev/null 2>&1; then
  echo "Installing Homebrew..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

# Load brew into current shell
if [ -x /opt/homebrew/bin/brew ]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

echo "Installing Brewfile packages..."
brew bundle --file="${DOTFILES}/Brewfile"

echo "Running install script..."
"${DOTFILES}/install.sh"

echo "Bootstrap complete."