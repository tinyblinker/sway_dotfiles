#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

# Helper function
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
__prompt_status() {
    local ec=$?
    local color='\[\e[32m\]'  # green
    [ "$ec" -ne 0 ] && color='\[\e[31m\]' # turn red when not-equal to 0
    PS1="[\u@\h$(__git_branch_prompt)${color}(${ec})\[\e[0m\]]\$ "
}

# Variables
PROMPT_COMMAND=__prompt_status


# Kbd style setting
set -o emacs
