#!/usr/bin/env bash
# Claude Code status line: starship's `claude-code` profile (see
# ~/.config/starship.toml) plus the 5h/7d plan limits, which starship lacks.
# Colors below are rewritten by theme-switch.

input=$(cat)

yellow="\033[38;2;249;226;175m"
green="\033[38;2;166;227;161m"
red="\033[38;2;243;139;168m"
reset="\033[0m"

icon_5h=$''
icon_7d=$''

# Prints "<icon> <label> <pct>%": green under 70%, yellow 70-89%, red 90%+
limit() {
  local icon=$1 label=$2 pct=${3%.*} color=$green
  [ -n "$pct" ] || return 0
  if [ "$pct" -ge 90 ]; then
    color=$red
  elif [ "$pct" -ge 70 ]; then
    color=$yellow
  fi
  printf "${color}%s %s %s%%${reset} " "$icon" "$label" "$pct"
}

# Limits are absent until the first response, and on API billing.
{ read -r cwd; read -r five_hour; read -r seven_day; } < <(jq -r '
  (.cwd // ""), (.rate_limits | (.five_hour.used_percentage // ""), (.seven_day.used_percentage // ""))
' <<< "$input")

# starship reads the directory from the process, not from the JSON
[ -n "$cwd" ] && cd "$cwd" 2>/dev/null
starship statusline claude-code <<< "$input"

limit "$icon_5h" 5h "$five_hour"
limit "$icon_7d" 7d "$seven_day"
