#!/usr/bin/env bash
# Portable application launcher used by the i3 config.
# Usage: launch.sh {terminal|browser|file-manager|app URL}
set -u

has() { command -v "$1" >/dev/null 2>&1; }

first() {
  for cmd in "$@"; do
    if has "$cmd"; then
      echo "$cmd"
      return 0
    fi
  done
  return 1
}

case "${1:-}" in
  terminal)
    cmd=$(first ghostty gnome-terminal xfce4-terminal konsole kitty alacritty xterm) || exit 1
    exec "$cmd"
    ;;
  browser)
    cmd=$(first brave-browser-stable brave-browser google-chrome-stable google-chrome chromium chromium-browser firefox) || {
      has xdg-open && exec xdg-open about:blank
      exit 1
    }
    exec "$cmd"
    ;;
  file-manager)
    cmd=$(first nautilus thunar nemo pcmanfm dolphin) || {
      has xdg-open && exec xdg-open "$HOME"
      exit 1
    }
    exec "$cmd"
    ;;
  app)
    url="${2:-}"
    [ -n "$url" ] || exit 1
    for cmd in brave-browser-stable brave-browser google-chrome-stable google-chrome chromium chromium-browser; do
      if has "$cmd"; then
        exec "$cmd" --app="$url"
      fi
    done
    has xdg-open && exec xdg-open "$url"
    exit 1
    ;;
  *)
    echo "usage: $0 {terminal|browser|file-manager|app URL}" >&2
    exit 2
    ;;
esac
