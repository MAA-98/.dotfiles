#!/bin/zsh
# Bootstrap shell config using GNU Stow.
# - removes conflicting old zsh config paths
# - applies the zsh_symlinks package
# - if doesn't exist, creates ~/.my_secrets with restricted permissions
# - restarts the shell

set -euo pipefail

DOTFILES_DIR="$HOME/.dotfiles"

## Get GNU Stow

if ! command -v stow >/dev/null 2>&1; then
  echo "GNU Stow is not installed. Install it first (e.g. brew install stow)."
  exit 1
fi

## Clean repo

if [[ ! -d "$DOTFILES_DIR" ]]; then
  echo "Dotfiles repo not found at: $DOTFILES_DIR"
  exit 1
fi
cd "$DOTFILES_DIR"

# Remove conflicting files in home directory
echo "Removing conflicting existing home paths..."
rm -f "$HOME/.zshrc"
rm -f "$HOME/.zprofile"
rm -f "$HOME/.tmux.conf"

# Remove confliciting binaries
echo "Removing conflicting existing binary paths..."
rm -f "$HOME/.local/bin/update-alacritty-theme"

# Remove .config symlink if it exists.
# Do not remove ~/.config if it is a real directory.
if [[ -L "$HOME/.config" ]]; then
  rm "$HOME/.config"
fi

# Remove any previous conflicting config so Stow can recreate it.
rm -rf "$HOME/.config/alacritty"
rm -rf "$HOME/.config/gh"
rm -rf "$HOME/.config/nvim"
rm -rf "$HOME/.config/zsh"

## Add symlinks

STOW_PACKAGES=(alacritty bin gh nvim tmux zsh)
echo "Applying stow packages: ${STOW_PACKAGES[*]}"
stow -t "$HOME" --restow "${STOW_PACKAGES[@]}"
echo "Finished applying stow packages."

## Add .my_secrets

# Create ~/.my_secrets if missing and lock permissions down.
SECRETS_FILE="$HOME/.my_secrets"

if [[ ! -e "$SECRETS_FILE" ]]; then
  echo "Creating empty $SECRETS_FILE"
  touch "$SECRETS_FILE"
  chmod 600 "$SECRETS_FILE"
else
  echo "$SECRETS_FILE already exists, skipping creation."
fi

echo "Restarting your shell to apply changes..."
exec zsh -l
