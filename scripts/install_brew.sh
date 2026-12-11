#!/bin/zsh
# Install Homebrew and Brewfile apps.

set -euo pipefail

if (( EUID == 0 )); then
  print -u2 "Run this script as your normal user, not with sudo."
  exit 1
fi

SCRIPT_DIR="${0:A:h}"
REPO_ROOT="${SCRIPT_DIR:h}"
BREWFILE="$REPO_ROOT/Brewfile"

if [[ ! -f "$BREWFILE" ]]; then
  echo "Brewfile not found at: $BREWFILE"
  exit 1
fi

find_brew() {
  if command -v brew >/dev/null 2>&1; then
    command -v brew
  elif [[ -x /opt/homebrew/bin/brew ]]; then
    print -r -- /opt/homebrew/bin/brew
  elif [[ -x /usr/local/bin/brew ]]; then
    print -r -- /usr/local/bin/brew
  else
    return 1
  fi
}

if ! BREW_BIN="$(find_brew)"; then
  print "Homebrew not found. Downloading installer..."

  INSTALLER="$(mktemp "${TMPDIR:-/tmp}/homebrew-install.XXXXXX")"
  trap 'rm -f -- "$INSTALLER"' EXIT

  curl -fsSL \
    https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh \
    -o "$INSTALLER"

  print "Installing Homebrew..."
  /bin/bash "$INSTALLER"

  if ! BREW_BIN="$(find_brew)"; then
    print -u2 "Homebrew was not found after installation."
    exit 1
  fi
fi

# Add `brew` to environment
eval "$("$BREW_BIN" shellenv)"

echo "Updating Homebrew..."
brew update

echo "Installing apps from Brewfile..."
brew bundle install --file "$BREWFILE"

echo "Cleaning up..."
brew cleanup

echo "Done."
