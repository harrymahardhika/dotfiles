#!/bin/bash
# Caps Lock indicator for Hyprlock

# Check if Caps Lock is on using sysfs (Wayland compatible)
if grep -q "1" /sys/class/leds/*::capslock/brightness 2>/dev/null; then
    echo "󰪛 CAPS LOCK"
else
    # hyprlock treats a completely empty label as a pending resource and
    # spams "Trying to update label..." on every dynamic-label refresh.
    # A single space is visually empty but keeps the label non-empty.
    echo " "
fi
