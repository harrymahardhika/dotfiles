#!/usr/bin/env bash
# Configure connected displays without hardcoding output names.
command -v xrandr >/dev/null 2>&1 || exit 0

mapfile -t outputs < <(xrandr --query 2>/dev/null | awk '$2 == "connected" {print $1}')
((${#outputs[@]} == 0)) && exit 0

# One display: let RandR pick the best mode.
if ((${#outputs[@]} == 1)); then
  xrandr --auto
  exit 0
fi

internal=""
external=""
for output in "${outputs[@]}"; do
  case "$output" in
    eDP-*|LVDS-*|PANEL-*) internal="$output" ;;
    *) [ -z "$external" ] && external="$output" ;;
  esac
done

[ -n "$internal" ] || internal="${outputs[0]}"

# External display to the left of the laptop panel (matches the old layout).
if [ -n "$external" ] && [ "$external" != "$internal" ]; then
  xrandr --output "$external" --auto --output "$internal" --auto --right-of "$external"
else
  xrandr --auto
fi
