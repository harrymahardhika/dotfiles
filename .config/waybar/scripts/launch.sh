#!/usr/bin/env bash
# Start waybar with the config for the running window manager.
dir="$HOME/.config/waybar"
config="$dir/config.jsonc"
pgrep -u "$UID" -x sway >/dev/null && config="$dir/sway-config.jsonc"
exec waybar -c "$config" -s "$dir/style.css"
