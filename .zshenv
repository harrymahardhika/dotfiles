# Read by every zsh, including non-interactive SSH commands (e.g. the herdr
# Android app), which never load .zshrc.
typeset -U path PATH
path=("$HOME/.local/bin" $path)
export PATH

# Claude Code writes bash-style commands: pass unmatched globs through
# instead of failing with "no matches found".
[[ -n $CLAUDECODE ]] && setopt NO_NOMATCH
