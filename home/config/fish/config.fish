# CachyOS + fish shell configuration

set -gx DOTFILES "$HOME/.dotfiles"
set -gx EDITOR nvim
set -gx VISUAL nvim

# User-local executables
fish_add_path -g "$HOME/.local/bin"
fish_add_path -g "$HOME/.cargo/bin"
fish_add_path -g "$HOME/.local/share/fnm"

# Tool initialization
if type -q fnm
    fnm env --use-on-cd | source
end

if type -q zoxide
    zoxide init fish | source
end

if type -q atuin
    atuin init fish | source
end

if type -q starship
    starship init fish | source
end

# Preferred command aliases
alias ll='lsd -alh'
alias la='lsd -a'
alias lt='lsd --tree'
alias ls='lsd'
alias cat='bat'
alias grep='rg'
alias rm='trash'
alias c='clear'
alias v='nvim'
alias g='git'
alias gs='git status'
alias ga='git add'
alias gc='git commit'
alias gcm='git commit -m'
alias gp='git push'
alias gl='git pull'
alias gd='git diff'
alias gb='git branch'
alias gco='git checkout'
alias gcb='git checkout -b'
alias gm='git merge'
alias gr='git rebase'
alias glog='git log --oneline --decorate --graph'
alias glogall='git log --oneline --decorate --graph --all'
alias glast='git log -1 HEAD'
alias update='$DOTFILES/scripts/update'
alias bootstrap='$DOTFILES/scripts/bootstrap'
alias check-docs='$DOTFILES/scripts/check-docs'
alias dotfiles='cd $DOTFILES'
alias dots='cd $DOTFILES'
alias reload='exec fish'
alias cls='clear'

if type -q python3
    alias py='python3'
    alias python='python3'
end

if type -q uv
    alias pip='uv pip'
    alias pip3='uv pip'
    alias venv='uv venv'
    alias uvtool='uv tool'
    alias uvinstall='uv tool install'
    alias uvlist='uv tool list'
    alias uvupgrade='uv tool upgrade --all'
    alias uvrun='uv run'
    alias uvsync='uv sync'
    alias uvadd='uv add'
end

if type -q xdg-open
    alias open='xdg-open'
    alias o='xdg-open'
    alias oo='xdg-open .'
end

# Directory shortcuts
abbr .. 'cd ..'
abbr ... 'cd ../..'
abbr .... 'cd ../../..'
abbr ..... 'cd ../../../..'
abbr dl 'cd ~/Downloads'
abbr dt 'cd ~/Desktop'
abbr doc 'cd ~/Documents'
abbr pn 'cd ~/Notes'
abbr pc 'cd ~/Projects'
abbr pcf 'cd ~/Projects/Forks'
abbr pcw 'cd ~/Projects/Work'
abbr pcp 'cd ~/Projects/Playground'
abbr pcr 'cd ~/Projects/Repos'
abbr pcl 'cd ~/Projects/Learning'
abbr conf 'cd ~/.config'
abbr logs 'cd /var/log'
