#!/usr/bin/env bash
set -euo pipefail

DOTFILES="${HOME}/dotfiles"

echo "Linking .zshrc"
ln -sf "${DOTFILES}/zsh/.zshrc" "${HOME}/.zshrc"

echo "Linking .zprofile"
ln -sf "${DOTFILES}/zsh/.zprofile" "${HOME}/.zprofile"

echo "Linking .gitconfig"
ln -sf "${DOTFILES}/git/.gitconfig" "${HOME}/.gitconfig"

#!/usr/bin/env bash
set -euo pipefail

# ¿What is it for
mkdir -p "${HOME}/.config