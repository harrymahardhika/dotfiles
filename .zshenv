# Read by every zsh, including non-interactive SSH commands (e.g. the herdr
# Android app), which never load .zshrc.
typeset -U path PATH
path=("$HOME/.local/bin" $path)
export PATH
