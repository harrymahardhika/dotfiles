# Editor and system prefs
export EDITOR="nvim"
export VISUAL="nvim"
export PAGER="less"
export LESS="-R"
export XDG_CONFIG_HOME="$HOME/.config"

# Language/Locale — LANG only; leave LC_ALL unset (it overrides every other
# locale category and is meant for short-lived, deliberate use).
export LANG="en_US.UTF-8"

# Android SDK
export ANDROID_HOME="$HOME/Android/Sdk"

# Golang
export GOPATH="$HOME/.go"

# bun
export BUN_INSTALL="$HOME/.bun"

# PATHs - Build once for efficiency
typeset -U path  # Remove duplicates automatically
path=(
  $HOME/.opencode/bin
  $BUN_INSTALL/bin
  $HOME/.cargo/bin
  $HOME/.composer/vendor/bin
  $HOME/.config/composer/vendor/bin
  $HOME/.local/bin
  $HOME/.local/share/pnpm/bin
  $HOME/.rbenv/bin
  /usr/local/go/bin
  $GOPATH/bin
  $ANDROID_HOME/emulator
  $ANDROID_HOME/platform-tools
  $ANDROID_HOME/tools
  $ANDROID_HOME/tools/bin
  /usr/local/bin
  /usr/bin
  /bin
  /usr/local/sbin
  /usr/sbin
  /sbin
  $path
)
export PATH

# bun completions
[ -s "$HOME/.bun/_bun" ] && source "$HOME/.bun/_bun"

if [ -r "$HOME/.secrets" ]; then
  # shellcheck source=/dev/null
  source "$HOME/.secrets"
fi
