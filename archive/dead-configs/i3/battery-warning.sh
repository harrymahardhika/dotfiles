#!/bin/bash

LOW_BATTERY=15
CRITICAL_BATTERY=5

# Run as a single loop even if i3 restarts.
if [[ "${1:-}" == "--loop" ]]; then
  mkdir -p "$HOME/.cache" || exit 1
  if command -v flock >/dev/null 2>&1; then
    exec 9>"$HOME/.cache/i3-battery-warning.lock"
    flock -n 9 || exit 0
  fi
  while true; do
    "$0"
    sleep 60
  done
fi

command -v notify-send >/dev/null 2>&1 || exit 0

# Find the first available battery (BAT0, BAT1, ...).
BAT_PATH=""
for candidate in /sys/class/power_supply/BAT*; do
  if [[ -f "$candidate/capacity" && -f "$candidate/status" ]]; then
    BAT_PATH="$candidate"
    break
  fi
done
[[ -n "$BAT_PATH" ]] || exit 0

BATTERY_LEVEL=$(<"$BAT_PATH/capacity")
BATTERY_STATUS=$(<"$BAT_PATH/status")

# Avoid duplicate notifications.
mkdir -p "$HOME/.cache" || exit 1
STATE_FILE="$HOME/.cache/.battery_warn_state"

if [[ "$BATTERY_STATUS" != "Charging" ]]; then
  if (( BATTERY_LEVEL <= CRITICAL_BATTERY )); then
    LAST_STATE=$(<"$STATE_FILE" 2>/dev/null)
    if [[ "$LAST_STATE" != "critical" ]]; then
      notify-send -u critical "⚠ Critical Battery" "Battery is at ${BATTERY_LEVEL}%. Plug in your charger!"
      echo "critical" > "$STATE_FILE"
    fi
  elif (( BATTERY_LEVEL <= LOW_BATTERY )); then
    LAST_STATE=$(<"$STATE_FILE" 2>/dev/null)
    if [[ "$LAST_STATE" != "low" ]]; then
      notify-send -u normal "⚠ Low Battery" "Battery is at ${BATTERY_LEVEL}%. Consider plugging in."
      echo "low" > "$STATE_FILE"
    fi
  else
    rm -f "$STATE_FILE"
  fi
else
  rm -f "$STATE_FILE"
fi
