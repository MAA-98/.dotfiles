#!/bin/zsh
# Bootstrap shell config using GNU Stow.
# - removes conflicting old zsh config paths
# - applies the zsh_symlinks package
# - if doesn't exist, creates ~/.my_secrets with restricted permissions
# - restarts the shell

# Bootstrap shell config using GNU Stow.
# - asks before removing existing configuration paths
# - applies the selected Stow packages
# - creates ~/.my_secrets if missing
# - starts a new login shell

set -euo pipefail

DOTFILES_DIR="$HOME/.dotfiles"
STOW_PACKAGES=(gh nvim tmux zsh ghostty)

# Only use colors when writing to a suitable terminal.
if [[ -t 1 && -z "${NO_COLOR:-}" && "${TERM:-}" != "dumb" ]]; then
  BLUE=$'\033[34m'
  GREEN=$'\033[32m'
  YELLOW=$'\033[33m'
  RED=$'\033[31m'
  RESET=$'\033[0m'
else
  BLUE=''
  GREEN=''
  YELLOW=''
  RED=''
  RESET=''
fi

info()    { printf '%s%s%s\n' "$BLUE" "$*" "$RESET"; }
success() { printf '%s%s%s\n' "$GREEN" "$*" "$RESET"; }
warning() { printf '%s%s%s\n' "$YELLOW" "$*" "$RESET"; }
error()   { printf '%s%s%s\n' "$RED" "$*" "$RESET" >&2; }

## Get GNU Stow
if ! command -v stow >/dev/null 2>&1; then
  error "GNU Stow is not installed or not on PATH."
  error "Install it first, for example: brew install stow"
  exit 1
fi

if [[ ! -d "$DOTFILES_DIR" ]]; then
  error "Dotfiles repo not found at: $DOTFILES_DIR"
  exit 1
fi

for package in "${STOW_PACKAGES[@]}"; do
  if [[ ! -d "$DOTFILES_DIR/$package" ]]; then
    error "Stow package not found: $DOTFILES_DIR/$package"
    exit 1
  fi
done

cd "$DOTFILES_DIR"


REMOVE_FILES=()
REMOVE_CONFIGS=()

for item in "$HOME/.zshrc" "$HOME/.zprofile" "$HOME/.tmux.conf"; do
  if [[ -e "$item" || -L "$item" ]]; then
    REMOVE_FILES+=("$item")
  fi
done

if [[ -L "$HOME/.config" ]]; then
  # Removing the symlink does not delete its target. Do not traverse it
  # to collect its children for deletion.
  REMOVE_FILES+=("$HOME/.config")
else
  for item in \
    "$HOME/.config/gh" \
    "$HOME/.config/nvim" \
    "$HOME/.config/ghostty" \
    "$HOME/.config/zsh"; do
    if [[ -e "$item" || -L "$item" ]]; then
      REMOVE_CONFIGS+=("$item")
    fi
  done
fi

if (( ${#REMOVE_FILES[@]} + ${#REMOVE_CONFIGS[@]} > 0 )); then
  warning "The following existing paths will be permanently removed:"
  for item in "${REMOVE_FILES[@]}" "${REMOVE_CONFIGS[@]}"; do
    printf '  %s\n' "$item"
  done

  warning "Config directories will be removed recursively."
  if [[ -L "$HOME/.config" ]]; then
    warning "~/.config is a symlink. Removing it leaves its target intact,"
    warning "but disconnects all configurations accessible through it."
  fi

  if [[ -t 0 ]] &&
     read -r "answer?Remove these paths and continue? [y/N] " &&
     [[ "$answer" == [yY] || "$answer" == [yY][eE][sS] ]]; then
    for item in "${REMOVE_FILES[@]}"; do
      info "Removing $item ..."
      rm -f -- "$item"
    done

    for item in "${REMOVE_CONFIGS[@]}"; do
      info "Removing $item ..."
      rm -rf -- "$item"
    done

    success "Existing paths removed."
  else
    warning "Cancelled. No paths were removed by this script."
    exit 1
  fi
else
  info "No existing paths to remove."
fi

info "Applying Stow packages: ${STOW_PACKAGES[*]}"
stow --target="$HOME" --no-folding --restow "${STOW_PACKAGES[@]}"
success "Finished applying Stow packages."

# Create ~/.my_secrets if missing and lock permissions down.
SECRETS_FILE="$HOME/.my_secrets"

if [[ -e "$SECRETS_FILE" || -L "$SECRETS_FILE" ]]; then
  info "$SECRETS_FILE already exists; leaving it unchanged."
else
  info "Creating empty $SECRETS_FILE"
  (
    umask 077
    setopt noclobber
    : > "$SECRETS_FILE"
  )
  success "Created $SECRETS_FILE with restricted permissions."
fi

info "Starting a new login shell..."
exec zsh -l
