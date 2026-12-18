
# Updates aren't real
DISABLE_UPDATE_PROMPT=true
zstyle ':omz:update' mode disabled

# Preferred editor for local and remote sessions
if [[ -n $SSH_CONNECTION ]]; then
    export EDITOR='vim'
else
    export EDITOR='nvim'
fi

# CD wrapper
z() {
    # Change directory to the specified path
    cd "$@" || return

    # Try eza with icons first
    if command -v eza &> /dev/null; then
        eza -1 --icons
    # Fallback to ls if eza is not available
    else
        ls -1
    fi
}

# Cat dir
catdir() {
    for file in *; do [ -f "$file" ] || continue; printf '\e[36m=== %s ===\e[0m\n' "$file"; cat -- "$file"; echo; done
}

#  General Aliases 
# General
alias c='clear'
alias s='sudo'
# History
alias h='history | rg'
alias hist='history'
# Git
alias gc="git add .; git commit -m"
alias gl="git pull"
alias gp="git push"
alias gpl="git log --pretty=format:'%h %ad %s'"
alias gcp="git add .; git commit -m m; git push"
# Misc
alias n='NVIM_APPNAME=nvim-lazy nvim'
alias sn='sudo nvim'
alias f='fzf --bind "enter:execute(sh -c '\''NVIM_APPNAME=nvim-lazy nvim {} || nvim {}'\'')+abort"'
alias nk='kitty $(pwd) &'
alias avenv="source venv/bin/activate"
alias lg='lazygit'
alias py='python'
alias y='yazi'
alias e='exit'
alias o='opencode'

# Pyenv
export PYENV_ROOT="$HOME/.pyenv"
[[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init -)"

# Enable vim keybindings
bindkey -v
# (Optional) Make ESC response snappier
export KEYTIMEOUT=1
