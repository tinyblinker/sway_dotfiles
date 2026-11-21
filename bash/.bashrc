#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

# Helper function
reload_bash() {
    source ~/.bashrc
}
__git_branch_prompt() {
    local branch oid
    if branch=$(git symbolic-ref --quiet --short HEAD 2>/dev/null); then
        printf '(%s)' "$branch"
    elif oid=$(git rev-parse --short HEAD 2>/dev/null); then
        printf '(detached:%s)' "$oid"
    fi
}

# Shell opts
shopt -s cmdhist # multi-line cmds as one history

# Alias
alias ls='ls --color=auto'
alias grep='grep --color=auto'
alias ll='ls -l --color=auto'
alias la='ls -al  --color=auto'

# PS1 setup
PS1='[\u@\H$(__git_branch_prompt)]\$ '

# Kbd style setting
set -o emacs
