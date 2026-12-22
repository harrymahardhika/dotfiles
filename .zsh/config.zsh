# Bindkeys
bindkey '^W' backward-kill-word
bindkey '^U' backward-kill-line

# Up/Down: prefix-based history search (Oh-My-Zsh style)
autoload -U up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search

bindkey -M emacs '^[[A' up-line-or-beginning-search
bindkey -M viins '^[[A' up-line-or-beginning-search
bindkey -M vicmd '^[[A' up-line-or-beginning-search
if [[ -n "${terminfo[kcuu1]}" ]]; then
  bindkey -M emacs "${terminfo[kcuu1]}" up-line-or-beginning-search
  bindkey -M viins "${terminfo[kcuu1]}" up-line-or-beginning-search
  bindkey -M vicmd "${terminfo[kcuu1]}" up-line-or-beginning-search
fi

bindkey -M emacs '^[[B' down-line-or-beginning-search
bindkey -M viins '^[[B' down-line-or-beginning-search
bindkey -M vicmd '^[[B' down-line-or-beginning-search
if [[ -n "${terminfo[kcud1]}" ]]; then
  bindkey -M emacs "${terminfo[kcud1]}" down-line-or-beginning-search
  bindkey -M viins "${terminfo[kcud1]}" down-line-or-beginning-search
  bindkey -M vicmd "${terminfo[kcud1]}" down-line-or-beginning-search
fi

# Better directory navigation
setopt AUTO_CD              # cd by typing directory name
setopt AUTO_PUSHD           # Make cd push old directory onto stack
setopt PUSHD_IGNORE_DUPS    # Don't push duplicates
setopt PUSHD_SILENT         # Don't print directory stack

# Completion improvements
setopt COMPLETE_IN_WORD     # Complete from both ends
setopt ALWAYS_TO_END        # Move cursor to end after completion
setopt AUTO_MENU            # Show completion menu on tab
setopt AUTO_LIST            # Automatically list choices
setopt MENU_COMPLETE        # Insert first match immediately

# Globbing improvements
setopt EXTENDED_GLOB        # Use extended globbing
setopt GLOB_DOTS            # Include dotfiles in glob

# FZF initialization
if [ -f ~/.fzf.zsh ]; then
  source ~/.fzf.zsh
elif [[ -f ~/.fzf/shell/completion.zsh ]]; then
  source ~/.fzf/shell/completion.zsh
fi

export FZF_DEFAULT_OPTS=" \
--color=bg+:#2a2a37,bg:#1f1f28,spinner:#dcd7ba,hl:#e46876 \
--color=fg:#dcd7ba,header:#e46876,info:#7aa89f,pointer:#dcd7ba \
--color=marker:#8992b2,fg+:#dcd7ba,prompt:#7aa89f,hl+:#e46876 \
--color=selected-bg:#2a2a37 \
--color=border:#2a2a37,label:#dcd7ba"
