# History
HISTSIZE=1000
SAVEHIST=1000
HISTFILE=~/.zsh_history

# Colors
autoload -U colors && colors

# Tab completion
autoload -U compinit && compinit

# Prompt - clean minimal with colors
PS1="%{$fg[cyan]%}%n%{$reset_color%}@%{$fg[blue]%}%m%{$reset_color%} %{$fg[yellow]%}%~%{$reset_color%} | "

# ls colors
alias ls='ls --color=auto'
alias ll='ls -la --color=auto'
alias grep='grep --color=auto'

# Useful aliases
alias ..='cd ..'
alias ...='cd ../..'# Created by newuser for 5.9
alias nanopaste='xclip -o -selection clipboard | xclip -selection primary'
export EDITOR=micro
export VISUAL=micro
