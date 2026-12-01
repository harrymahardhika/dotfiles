#!/bin/bash
# i3lock helper: use a random wallpaper from the active theme when possible.
command -v i3lock >/dev/null 2>&1 || exit 0

THEME_STATE="$HOME/.cache/theme-current"
THEME="mocha"
[[ -f "$THEME_STATE" ]] && THEME=$(<"$THEME_STATE")

WALLPAPER_DIR="$HOME/wallpapers/$THEME"
[[ -d "$WALLPAPER_DIR" ]] || WALLPAPER_DIR="$HOME/wallpapers"

IMAGE=""
if [[ -d "$WALLPAPER_DIR" ]]; then
  IMAGE=$(find "$WALLPAPER_DIR" -maxdepth 1 -type f \
    \( -iname '*.png' -o -iname '*.jpg' -o -iname '*.jpeg' \) -print 2>/dev/null | shuf -n 1)
fi

# No image available: plain lock screen still works.
[[ -n "$IMAGE" ]] || exec i3lock

# Prefer a properly scaled background if ImageMagick and xrandr are present.
if command -v convert >/dev/null 2>&1 && command -v xrandr >/dev/null 2>&1; then
  SCREEN_RES=$(xrandr 2>/dev/null | awk '/\*/ {print $1; exit}')
  TMPBG="${TMPDIR:-/tmp}/i3lock-bg.png"
  if [[ -n "$SCREEN_RES" ]] && convert "$IMAGE" -resize "${SCREEN_RES}^" -gravity center -extent "$SCREEN_RES" "$TMPBG"; then
    exec i3lock --image="$TMPBG"
  fi
fi

exec i3lock --image="$IMAGE"
