# ~/.bashrc - Devcontainer dotfiles

# If not running interactively, don't do anything
case $- in
    *i*) ;;
      *) return;;
esac

# ---------- History ----------
HISTCONTROL=ignoreboth
HISTSIZE=10000
HISTFILESIZE=20000
shopt -s histappend

# ---------- Shell options ----------
shopt -s checkwinsize
shopt -s globstar 2>/dev/null
shopt -s cdspell 2>/dev/null

# ---------- Colors ----------
export CLICOLOR=1
export TERM=xterm-256color

# ---------- Path ----------
export PATH="$HOME/.local/bin:$HOME/bin:$PATH"

# ---------- Editor ----------
export EDITOR="code --wait"
export VISUAL="$EDITOR"

# ---------- FZF ----------
if command -v fzf &>/dev/null; then
    # FZF with ripgrep for file search
    if command -v rg &>/dev/null; then
        export FZF_DEFAULT_COMMAND='rg --files --hidden --follow --glob "!.git"'
    fi
    export FZF_DEFAULT_OPTS='--height 40% --layout=reverse --border'

    # Source fzf keybindings and completion if available
    [ -f /usr/share/doc/fzf/examples/key-bindings.bash ] && source /usr/share/doc/fzf/examples/key-bindings.bash
    [ -f /usr/share/bash-completion/completions/fzf ] && source /usr/share/bash-completion/completions/fzf
fi

# ---------- Bash completion ----------
if ! shopt -oq posix; then
    if [ -f /usr/share/bash-completion/bash_completion ]; then
        . /usr/share/bash-completion/bash_completion
    elif [ -f /etc/bash_completion ]; then
        . /etc/bash_completion
    fi
fi

# ---------- Source dotfiles modules ----------
DOTFILES_SHELL_DIR="$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")/shell"
if [ -d "$DOTFILES_SHELL_DIR" ]; then
    for f in "$DOTFILES_SHELL_DIR"/*.sh; do
        [ -r "$f" ] && source "$f"
    done
fi
