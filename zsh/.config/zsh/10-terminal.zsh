# 10-terminal.zsh
# Terminal/presentation-related shell setup.

# Prompt
PROMPT='%F{yellow}%~%f %F{cyan}❯%f '
RPROMPT=''
# Path completion doesn't ignore hidden files
setopt GLOB_DOTS

# If we're in Alacritty, update theme/colors on startup
if [[ -n "$ALACRITTY_WINDOW_ID" ]]; then
  command -v update-alacritty-theme >/dev/null 2>&1 && update-alacritty-theme
fi
