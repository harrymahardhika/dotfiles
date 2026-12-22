# Completion styling (Oh-My-Zsh parity without OMZ)
zstyle ':completion:*' menu select

# Case-insensitive (all), partial-word and substring completion
zstyle ':completion:*' matcher-list \
  'm:{a-zA-Z}={A-Za-z}' \
  'r:|[._-]=* r:|=*' \
  'l:|=* r:|=*'

# Group matches and describe
zstyle ':completion:*' group-name ''
zstyle ':completion:*' format '%F{yellow}-- %d --%f'
zstyle ':completion:*:descriptions' format '%F{yellow}-- %d --%f'
zstyle ':completion:*:messages' format '%F{yellow}-- %d --%f'
zstyle ':completion:*:warnings' format '%F{red}-- no matches --%f'

# Colored completion list
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"

# Cache completion results
zstyle ':completion:*' use-cache on
zstyle ':completion:*' cache-path "$HOME/.zcompcache"

# Ignore duplicate completion options
zstyle ':completion:*' ignore-parents parent pwd ..

# Offer corrections for misspelled commands
zstyle ':completion::correct:*' insert true
