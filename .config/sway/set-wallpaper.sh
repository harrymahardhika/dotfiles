#!/bin/bash

THEME=$(cat "$HOME/.cache/theme-current" 2>/dev/null || echo mocha)
WALLPAPER_DIR="$HOME/wallpapers/$THEME"
[ -d "$WALLPAPER_DIR" ] || WALLPAPER_DIR="$HOME/wallpapers"

echo "Setting wallpaper from $WALLPAPER_DIR"

# awww is the renamed swww; use whichever is installed
if command -v awww >/dev/null 2>&1; then
    WW=awww
else
    WW=swww
fi

if ! "$WW" query >/dev/null 2>&1; then
    "$WW-daemon" >/dev/null 2>&1 &
    for _ in $(seq 30); do
        "$WW" query >/dev/null 2>&1 && break
        sleep 0.1
    done
fi

if [ -d "$WALLPAPER_DIR" ]; then
    IMAGE=$(find -L "$WALLPAPER_DIR" -type f | shuf -n 1)

    # Set wallpaper with a smooth transition
    "$WW" img "$IMAGE" \
      --transition-type any \
      --transition-fps 60 \
      --transition-duration 2
fi
