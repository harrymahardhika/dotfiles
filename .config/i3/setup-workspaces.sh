#!/usr/bin/env bash
# Dynamically place workspaces on connected outputs.
# Avoids hardcoded names like eDP-1 / HDMI-2, which differ on Ubuntu.
set -u

command -v xrandr >/dev/null 2>&1 || exit 0
command -v i3-msg >/dev/null 2>&1 || exit 0

# Wait briefly for i3's IPC to become available during startup.
for _ in $(seq 1 20); do
  i3-msg -t get_outputs >/dev/null 2>&1 && break
  sleep 0.25
done

mapfile -t outputs < <(xrandr --query 2>/dev/null | awk '$2 == "connected" {print $1}')
((${#outputs[@]} == 0)) && exit 0

# Single display: let i3 place workspaces naturally.
((${#outputs[@]} == 1)) && exit 0

# Prefer the built-in panel as the "primary" output.
primary="${outputs[0]}"
for output in "${outputs[@]}"; do
  case "$output" in
    eDP-*|LVDS-*|PANEL-*) primary="$output"; break ;;
  esac
done

secondary=""
for output in "${outputs[@]}"; do
  if [ "$output" != "$primary" ]; then
    secondary="$output"
    break
  fi
done
[ -n "$secondary" ] || exit 0

# Keep the original layout: ws1 on the internal display, ws2-ws10 on external.
i3-msg "workspace 1 output $primary" >/dev/null 2>&1
for n in {2..10}; do
  i3-msg "workspace $n output $secondary" >/dev/null 2>&1
done
