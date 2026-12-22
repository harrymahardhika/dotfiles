# General
alias cl="clear"

# Laravel
alias getrekt="vendor/bin/rector"
alias mig="pa migrate"
alias miro="pa migrate:rollback"
alias p="vendor/bin/pest"
alias pa="php artisan"
alias pc="vendor/bin/pest --coverage-html coverage-report"
alias pcov="vendor/bin/pest --coverage"
alias pcp="vendor/bin/pest --coverage-html coverage-report --parallel"
alias pf="vendor/bin/pest --filter"
alias pg="vendor/bin/pest --group"
alias pint="vendor/bin/pint"
alias pp="vendor/bin/pest --parallel"
alias pstan="vendor/bin/phpstan analyse"
alias rekt="vendor/bin/rector"
alias rl="php artisan route:list"
alias seed="pa db:seed"
alias tink="pa tinker"

# PHP switchers
alias php83="$HOME/scripts/php-switch.sh 8.3"
alias php84="$HOME/scripts/php-switch.sh 8.4"

# Node/NPM/Yarn
alias npmi="npm install"
alias nrd="npm run dev"
alias nrb="npm run build"
alias nrf="npm run format"
alias yrd="yarn run dev"
alias yrw="yarn run watch"
alias yrp="yarn run production"
alias jsf="npm run format && npm run lint && npm run type-check"
alias cleanp="rm -r node_modules; rm package-lock.json; npm i"
alias ddp="npm dedupe && npm prune"

# Utilities
alias profile="vim ~/.zshrc"
alias reload="source ~/.zshrc"
alias v="nvim"
alias lg="lazygit"
alias hyprland="uwsm start hyprland.desktop"
alias clear_swap="sudo swapoff -a && sudo swapon -a"
alias home="cd ~"

# Custom scripts
alias change-wallpaper="$HOME/scripts/set-wallpaper.sh"
alias nvim-switch="$HOME/scripts/nvim-switch.sh"
alias nvim-cleanup="$HOME/scripts/nvim-cleanup.sh"
alias php-switch="$HOME/scripts/php-switch.sh"
alias updateall="$HOME/updateall"
alias changelog="$HOME/scripts/changelog.sh"
alias battery_limit="$HOME/scripts/battery_limit.sh"
alias trash-cleanup="$HOME/scripts/trash-cleanup.sh"
alias theme-switch="$HOME/scripts/theme-switch.sh"
alias theme-pick="$HOME/scripts/theme-pick.sh"
alias waybar-style="$HOME/scripts/waybar-style.sh"

# VPN (UII, strongSwan); RTMIN+9 refreshes waybar's custom/vpn
alias vpn-uii-up='sudo systemctl start strongswan && sudo swanctl --load-all && sudo swanctl --initiate --child uii && pkill -RTMIN+9 waybar'
alias vpn-uii-down='sudo swanctl --terminate --ike uii; sudo systemctl stop strongswan && pkill -RTMIN+9 waybar'

# Git
alias gs='git status'
alias gd='git diff'
alias gpl='git pull'
alias gco='git checkout'
alias gcb='git checkout -b'
alias ga='git add'
alias gcm="git commit -m"
alias gca='git commit --amend'
alias wip="git add . && git commit -m 'wip'"
alias nah="git reset --hard; git clean -df"
alias csd="gd --staged | wl-copy"
alias gdsc="git diff --staged | wl-copy"

# Python/Django
alias dje="source ~/.virtualenvs/djangoenv/bin/activate"
alias python="python3"
alias p3="python3"
# alias pm="python3 manage.py"

# Paru aliases
alias pru='paru -Syu'
alias pri='paru -S'
alias prs='paru -Ss'
alias prr='paru -Rns'

# --- Oh-My-Zsh ported aliases (supplements existing gs/gd/gpl/gco/gcb/ga/gcm/gca) ---

# General
alias l='ls -lF'
alias la='ls -lA'
alias ll='ls -la'
alias ls='ls --color=auto'
alias md='mkdir -p'
alias rd='rmdir'
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias -- -='cd -'
alias 1='cd -1'
alias 2='cd -2'
alias 3='cd -3'
alias 4='cd -4'
alias 5='cd -5'
alias 6='cd -6'
alias 7='cd -7'
alias 8='cd -8'
alias 9='cd -9'
alias lsa='ls -lah'
alias h='history'
alias j='jobs'
alias path='echo -e ${PATH//:/\\n}'

# Git
alias g='git'
alias gc='git commit'
alias gl='git pull'
alias gp='git push'
alias gf='git fetch'
alias gm='git merge'
alias gr='git remote'
alias gra='git remote add'
alias grv='git remote -v'
alias gcl='git clone'
alias gb='git branch'
alias gsb='git status -sb'
alias gss='git status -s'
alias gcam='git commit -a -m'
alias gclean='git reset --hard && git clean -df'
alias gpristine='git reset --hard && git clean -dfx'
