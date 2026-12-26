#!/usr/bin/env bash
# Script to enable sway systemd services

set -euo pipefail

# Refuse to run where removing the autostart links would break another desktop.
# XDG_CURRENT_DESKTOP is empty on a TTY or over SSH, which is fine.
problem=""
if ! command -v sway >/dev/null 2>&1; then
  problem="sway is not installed"
elif [[ -n "${XDG_CURRENT_DESKTOP:-}" && "${XDG_CURRENT_DESKTOP,,}" != *sway* ]]; then
  problem="the current desktop is $XDG_CURRENT_DESKTOP, not sway"
fi

if [[ -n "$problem" && "${1:-}" != "--force" ]]; then
  echo "Warning: $problem." >&2
  echo "This script removes the default.target autostart links for waybar, udiskie and others." >&2
  echo "Nothing was changed. To run it anyway: $0 --force" >&2
  exit 1
fi

echo "Step 1: Restowing dotfiles to create systemd service symlinks..."
cd ~/dotfiles
stow --restow .

echo ""
echo "Step 2: Reloading systemd daemon..."
systemctl --user daemon-reload

echo ""
echo "Step 3: Enabling sway systemd user services..."

# Other services are started by the sway config once the session is ready.

# Stow links some of them into default.target, which starts them before sway is
# ready. Remove those links on this machine.
for unit in waybar swayidle cliphist dunst udiskie; do
  rm -f "$HOME/.config/systemd/user/default.target.wants/$unit.service"
done
systemctl --user daemon-reload

# Enable battery warning timer
systemctl --user enable battery-warning.timer

echo ""
echo "Timer enabled. Log in to sway again to start the other services."
echo ""
echo "To check status:"
echo "  systemctl --user status waybar swayidle cliphist dunst udiskie"
echo "  systemctl --user list-timers"
