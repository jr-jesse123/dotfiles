# Aliases for modern CLI tools

# ls → eza
if command -v eza &>/dev/null; then
    alias ls='eza --icons --group-directories-first'
    alias ll='eza -l --icons --group-directories-first'
    alias la='eza -la --icons --group-directories-first'
    alias lt='eza --tree --level=2 --icons'
fi

# cat → bat
if command -v bat &>/dev/null; then
    alias cat='bat --paging=never --style=plain'
    alias catp='bat'
fi

# Git shortcuts
alias g='git'
alias gs='git status'
alias gd='git diff'
alias gl='git log --oneline -20'
alias gp='git pull'
alias gc='git commit'
alias ga='git add'
alias gco='git checkout'
alias gb='git branch'

# General
alias ..='cd ..'
alias ...='cd ../..'
alias grep='grep --color=auto'
alias df='df -h'
alias du='du -h'
