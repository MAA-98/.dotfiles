#!/bin/zsh

# Script for debloating before installing tools:
# - Safely deletes a few default apps (GarageBand, Keynote, Numbers,
#   iMovie), but not Pages.
# - Deletes large audio files possibly still around from GarageBand
# - Turns off recent apps in Dock
# - Auto hiding Dock, no delay and quicker animation.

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
error()   { printf '%s%s%s\n' "$RED" "$*" "$RESET"; }

# Bloatware apps to be deleted:
BLOAT_APPS=(
  "/Applications/GarageBand.app"
  "/Applications/Keynote.app"
  "/Applications/Numbers.app"
  "/Applications/iMovie.app"
)

for app in "${BLOAT_APPS[@]}"; do
  if [[ -d "$app" ]]; then
    info "Deleting $app ..."
    if sudo rm -rf -- "$app"; then
      success "$app deleted successfully."
    else
      error "Failed to delete $app."
    fi
  else
    warning "$app not found; skipping."
  fi
done

info "App deletion process complete."

# Deleting some files for GarageBand and Logic which 
# are large and could be still be around
warning "These directories may contain shared Logic or other audio content:"
printf '  %s\n' "${AUDIO_PATHS[@]}"

AUDIO_PATHS=(
  "/Library/Application Support/GarageBand"
  "/Library/Application Support/Logic"
  "/Library/Audio/Apple Loops"
)

warning "These directories may contain shared Logic or other audio content:"
printf '  %s\n' "${AUDIO_PATHS[@]}"

if [[ -t 0 ]] &&
   read -r "answer?Permanently delete these directories? [y/N] " &&
   [[ "$answer" == [yY] || "$answer" == [yY][eE][sS] ]]; then
  for audio_dir in "${AUDIO_PATHS[@]}"; do
    if [[ -e "$audio_dir" || -L "$audio_dir" ]]; then
      if sudo rm -rf -- "$audio_dir"; then
        success "$audio_dir deleted successfully."
      else
        error "Failed to delete $audio_dir."
      fi
    else
      warning "$audio_dir not found; skipping."
    fi
  done
else
  warning "Audio content removal skipped."
fi

info "Clearing Dock..."
# Remove pinned app icons from the Dock.
defaults write com.apple.dock persistent-apps -array
# Remove pinned files, folders and stacks
defaults write com.apple.dock persistent-others -array
# Get rid of recent apps in the Dock
defaults write com.apple.dock show-recents -bool false

info "Enabling Dock auto-hide and reducing animation delays..."

defaults write com.apple.dock autohide -bool true
defaults write com.apple.dock autohide-delay -float 0
defaults write com.apple.dock autohide-time-modifier -float 0.1

# Apply all Dock settings with one restart.
if killall Dock; then
  success "Dock restarted."
else
  error "Could not restart Dock; settings may apply at the next login."
fi

