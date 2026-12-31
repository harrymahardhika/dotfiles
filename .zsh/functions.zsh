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

# A dropped connection (exit 255) leaves modes set by remote TUIs (tmux, nvim,
# Claude Code) active, so mouse movement types garbage at the local prompt.
ssh() {
  command ssh "$@"
  local ret=$? key
  if (( ret == 255 )) && [[ -t 0 && -t 1 ]]; then
    # Mouse tracking, focus reporting, bracketed paste, synchronized output
    printf '\e[?1000l\e[?1002l\e[?1003l\e[?1006l\e[?1004l\e[?2004l\e[?2026l'
    # Kitty keyboard flags are per screen: pop, leave the alternate screen, pop.
    printf '\e[<9u\e[?47l\e[<9u'
    # Colors, scroll region, cursor. Go to the bottom row, since the cursor's
    # remote position could be on top of local output.
    printf '\e[0m\e[r\e[999;1H\e[?25h'
    # Discard mouse events that were already queued as input
    while read -t 0.1 -s -k 1 key; do :; done
    # ssh's own error may have been on the screen we just left
    print -u2 "\nssh: connection failed or lost (exit 255)"
  fi
  return $ret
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

# List herdr agents as a table: `agents` for local, `agents iris` for a machine
agents() {
  local out
  out=$(herdr ${1:+--machine} ${1:+"$1"} agent list) || return
  {
    print 'STATUS\tWORKSPACE\tAGENT\tDIRECTORY'
    jq -r --arg home "$HOME" '.result.agents
      | sort_by(.workspace_id, .agent_status)[]
      | [.agent_status, .workspace_id,
         (.terminal_title_stripped // .name // "-"),
         (.cwd // "-" | if startswith($home) then "~" + .[($home | length):] else . end)]
      | @tsv' <<< "$out"
  } | column -t -s $'\t'
}
