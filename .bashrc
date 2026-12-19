#!/bin/bash

case $- in
  *i*) ;;
  *) return ;;
esac

# Base prompt (fallback if git helper isn't available)
PS1='\[\e[1m\] \[\e[0m\]λ\[\e[1m\] \[\e[0;92m\]\w \[\e[91;1m\] \[\e[0m\]'

# Git branch/status from git's own prompt helper
if [[ -r /usr/share/git/completion/git-prompt.sh ]]; then
    GIT_PS1_SHOWDIRTYSTATE=1
    GIT_PS1_SHOWUNTRACKEDFILES=1
    GIT_PS1_SHOWSTASHSTATE=1
    GIT_PS1_SHOWCOLORHINTS=1
    source /usr/share/git/completion/git-prompt.sh
    PS1='\[\e[1m\] \[\e[0m\]λ\[\e[1m\] \[\e[0;92m\]\w\[\e[0m\]$(__git_ps1 " (%s)") \[\e[91;1m\] \[\e[0m\]'
fi

set -o emacs

if [[ ":$PATH:" != *":$HOME/.local/bin:"* ]]; then
    PATH="$HOME/.local/bin${PATH:+:$PATH}"
fi
export PATH
export GPG_TTY=$(tty)
export EDITOR=nano
export VISUAL=nano

shopt -s cdspell
shopt -s dirspell
shopt -s histappend
export HISTSIZE=10000
export HISTFILESIZE=20000
export HISTCONTROL="erasedups:ignorespace"

#  Better tab completion (readline)
bind 'set completion-ignore-case on'
bind 'set colored-stats on'

alias ls="ls --color=auto"
alias la="ls -ah  --group-directories-first --color=auto"
alias ll="ls -ahl --group-directories-first --color=auto"
alias c='clear'
alias ..="cd .."
alias mv="mv -v"
alias mkdir="mkdir -pv"
alias rm="rm -v"
alias grep='grep --color=auto'
