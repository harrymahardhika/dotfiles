phpserver () {
  local port="${1:-0}"
  php -S "localhost:800$port"
}
alias sv=phpserver

sudo() {
  # If credentials are cached, no prompt needed.
  if ! command sudo -n true 2>/dev/null; then
    command -v notify-send >/dev/null && \
      notify-send -u critical "sudo password required" "Command: $*"
    printf '\a'  # terminal bell
  fi
  command sudo "$@"
}

# Directory stack viewer (OMZ helper)
d() {
  if [[ -n "$1" ]]; then
    dirs "$@"
  else
    dirs -v | head -n 10
  fi
}
compdef _dirs d

# Clipboard helpers (Wayland primary, X11 fallback)
clipcopy() {
  if command -v wl-copy >/dev/null 2>&1; then
    wl-copy "$@"
  elif command -v xclip >/dev/null 2>&1; then
    xclip -selection clipboard "$@"
  else
    print -u2 "clipcopy: no clipboard tool found"
    return 1
  fi
}

clippaste() {
  if command -v wl-paste >/dev/null 2>&1; then
    wl-paste "$@"
  elif command -v xclip >/dev/null 2>&1; then
    xclip -selection clipboard -o "$@"
  else
    print -u2 "clippaste: no clipboard tool found"
    return 1
  fi
}
