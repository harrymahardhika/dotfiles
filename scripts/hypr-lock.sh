#!/usr/bin/env bash
# hypr-lock.sh — health-checked hyprlock launcher for hypridle's lock_cmd.
#
# `pidof hyprlock || hyprlock` is not enough here: after suspend/resume
# hyprlock can lose its lock surface while the process stays alive, so pidof
# succeeds and hypridle never starts a new locker. Ask Hyprland whether a live
# locker actually owns the session instead of trusting the pid.
set -uo pipefail

command -v hyprctl >/dev/null 2>&1 || exec hyprlock

state="$(hyprctl --instance 0 eval 'hl.clear_crashed_lockscreen()' 2>&1 || true)"
case "$state" in
  *"locked with a client"*)
    # A real locker already owns the session; don't stack another one.
    exit 0
    ;;
esac

# Any surviving hyprlock process is orphaned at this point: the session is
# either unlocked, or a crashed-lockscreen state was just cleared above.
# Remove it so it cannot keep blocking the next launch via pidof.
for pid in $(pgrep -x hyprlock 2>/dev/null); do
  kill "$pid" 2>/dev/null || true
done
sleep 0.2
for pid in $(pgrep -x hyprlock 2>/dev/null); do
  kill -9 "$pid" 2>/dev/null || true
done

exec hyprlock
