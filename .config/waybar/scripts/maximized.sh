#!/usr/bin/env bash
# Waybar custom module: flags a maximized/fullscreen active window. The flag
# survives column resizes, so a window can be maximized without looking it.
# Refreshed by hyprland.lua via SIGRTMIN+10.
state=$(hyprctl activewindow -j 2>/dev/null | jq -r '.fullscreen // 0' 2>/dev/null)

case "$state" in
  1) printf '{"text":"󰊓 MAX","class":"maximized","tooltip":"Maximized (SUPER+G to restore)"}\n' ;;
  2 | 3) printf '{"text":"󰊓 FULL","class":"fullscreen","tooltip":"Fullscreen (SUPER+F to restore)"}\n' ;;
  *) printf '{"text":""}\n' ;;
esac
