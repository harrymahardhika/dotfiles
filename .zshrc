# Set default user for prompt shortening
export DEFAULT_USER="harry"

# Initialize completion (was previously handled by Oh-My-Zsh's lib/completion.zsh).
# Must run before Antidote plugins that call compdef at load time.
autoload -Uz compinit && compinit

# Load Antidote and plugins
if [[ -r "$HOME/.antidote/antidote.zsh" ]]; then
  source "$HOME/.antidote/antidote.zsh"
  antidote load < <(grep -v '^zsh-users/zsh-syntax-highlighting$' "$HOME/.zsh_plugins.txt")
else
  print -u2 "antidote: missing $HOME/.antidote/antidote.zsh; run scripts/antidote-bootstrap.sh"
fi

# Starship prompt (replaces custom .zsh/prompt.zsh)
eval "$(starship init zsh)"

# Blank line between prompts, but not above the first one or after clear/reset
_prompt_gap() { [[ -n $_prompt_drawn ]] && print; _prompt_drawn=1 }
_prompt_gap_reset() { [[ $1 == (clear|reset) ]] && unset _prompt_drawn }
autoload -Uz add-zsh-hook
add-zsh-hook precmd _prompt_gap
add-zsh-hook preexec _prompt_gap_reset

# Load custom configuration (before syntax highlighting per AGENTS.md order)
for config_file in ~/.zsh/*.zsh; do
  source "$config_file"
done

# Load syntax highlighting last among plugins so it can hook the final widget state.
if [[ -r "$HOME/.cache/antidote/https-COLON--SLASH--SLASH-github.com-SLASH-zsh-users-SLASH-zsh-syntax-highlighting/zsh-syntax-highlighting.plugin.zsh" ]]; then
  source "$HOME/.cache/antidote/https-COLON--SLASH--SLASH-github.com-SLASH-zsh-users-SLASH-zsh-syntax-highlighting/zsh-syntax-highlighting.plugin.zsh"
fi

# Load FZF key bindings last so reverse search stays bound.
if [[ -f "$HOME/.fzf/shell/key-bindings.zsh" ]]; then
  source "$HOME/.fzf/shell/key-bindings.zsh"
elif [[ -f "$HOME/.fzf.zsh" ]]; then
  source "$HOME/.fzf.zsh"
fi


# Added by Antigravity CLI installer (made portable; deduped by typeset -U in exports.zsh)
export PATH="$HOME/.local/bin:$PATH"
