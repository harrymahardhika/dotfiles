#!/usr/bin/env bash
# Apply touchpad settings to any detected touchpad (Synaptics, ELAN, libinput).
command -v xinput >/dev/null 2>&1 || exit 0

set_prop() {
  local device="$1" prop="$2"
  shift 2
  xinput list-props "$device" 2>/dev/null | grep -qF "$prop" || return 0
  xinput set-prop "$device" "$prop" "$@" >/dev/null 2>&1
}

while IFS= read -r touchpad; do
  [ -n "$touchpad" ] || continue
  set_prop "$touchpad" "libinput Tapping Enabled" 1
  set_prop "$touchpad" "libinput Natural Scrolling Enabled" 1
  set_prop "$touchpad" "libinput Accel Speed" 0.5
  set_prop "$touchpad" "libinput Scroll Method Enabled" 0 0 1
  set_prop "$touchpad" "libinput Disable While Typing Enabled" 1
done < <(xinput list --name-only 2>/dev/null | grep -i 'touchpad' || true)
