#!/usr/bin/env bash
# swaylock in the active theme's colors and wallpaper (read at lock time)

THEME=$(cat "$HOME/.cache/theme-current" 2>/dev/null || echo mocha)
PALETTE="$HOME/dotfiles/themes/palettes/$THEME.palette"
[ -f "$PALETTE" ] || PALETTE="$HOME/dotfiles/themes/palettes/mocha.palette"

color() { grep -m1 "^$1=" "$PALETTE" | cut -d= -f2 | awk '{print $1}'; }

WALLPAPER_DIR="$HOME/wallpapers/$THEME"
[ -d "$WALLPAPER_DIR" ] || WALLPAPER_DIR="$HOME/wallpapers"
IMAGE=$(find -L "$WALLPAPER_DIR" -type f | shuf -n 1)

swaylock \
  -f \
  -i "$IMAGE" \
  --color "$(color base)" \
  --indicator-idle-visible \
  --indicator-radius 120 \
  --indicator-thickness 10 \
  --ring-color "$(color border_accent)" \
  --inside-color "$(color base)" \
  --line-color "$(color base)" \
  --key-hl-color "$(color success)" \
  --bs-hl-color "$(color error)" \
  --text-color "$(color text)"
