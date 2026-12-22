#!/usr/bin/env bash
# Guarded one-time autostart for i3. Missing programs are skipped silently,
# which keeps the same config usable on Arch and on a stock Ubuntu install.
set -u

run() {
  command -v "$1" >/dev/null 2>&1 || return 0
  "$@" &
}

# Freedesktop autostart entries: disabled while debugging dead keyboard input
# on Ubuntu (dex may start a system input method).
# run dex --autostart --environment i3

# Lock the screen on suspend/lid close
if command -v xss-lock >/dev/null 2>&1 && command -v i3lock >/dev/null 2>&1; then
  xss-lock --transfer-sleep-lock -- i3lock --nofork &
fi

# Display and input setup
if command -v xrandr >/dev/null 2>&1 && [ -x "$HOME/.config/i3/screen-settings.sh" ]; then
  "$HOME/.config/i3/screen-settings.sh" &
fi
if command -v xinput >/dev/null 2>&1 && [ -x "$HOME/.config/i3/xinput-settings.sh" ]; then
  "$HOME/.config/i3/xinput-settings.sh" &
fi

# Compositor
if command -v picom >/dev/null 2>&1 && [ -x "$HOME/.config/picom/launch.sh" ]; then
  "$HOME/.config/picom/launch.sh" &
fi

# Wallpaper (theme-aware script first, plain feh fallback)
if [ -x "$HOME/scripts/set-wallpaper.sh" ]; then
  "$HOME/scripts/set-wallpaper.sh" &
elif command -v feh >/dev/null 2>&1 && [ -d "$HOME/wallpapers" ]; then
  feh --bg-scale --randomize "$HOME/wallpapers" &
fi

# Daemons
run dunst
run udiskie -n
if command -v dropbox >/dev/null 2>&1; then
  dropbox start &
fi

exit 0
