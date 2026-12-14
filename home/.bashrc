for path_entry in "$HOME/.local/bin" "$HOME/.scripts" "$HOME/perl5/bin"; do
    case ":$PATH:" in
        *":$path_entry:"*) ;;
        *) PATH="$path_entry:$PATH" ;;
    esac
done
unset path_entry
export PATH

# ranger :terminal command. Qtile starts from this shell (qinit), so its apps
# inherit it here; environment.d covers systemd-activated apps.
export TERMCMD=alacritty

# 1. Exit if not running interactively
[[ $- != *i* ]] && return

# 2. Shell Options
shopt -s checkwinsize
shopt -s histappend
HISTSIZE=100000
HISTFILESIZE=200000
HISTCONTROL=ignoreboth:erasedups
shopt -s expand_aliases

# 3. Completion
if [ -r /usr/share/bash-completion/bash_completion ]; then
    . /usr/share/bash-completion/bash_completion
fi

# 4. Prompt (PS1)
C_ROJO='\[\033[1;31m\]'
C_AZUL='\[\033[1;34m\]'
C_LBLU='\[\033[1;36m\]'
C_BOLD='\[\033[1m\]'

C_RESET='\[\033[00m\]'

if [[ "$TERM" == "linux" ]]; then
    SYMBOL='$'
else
    SYMBOL="❯"
fi

if [[ ${EUID} == 0 ]]; then
    PS1="${C_ROJO}|\u${C_LBLU}@\h${C_ROJO} ${C_RESET}${C_BOLD}\W${C_ROJO} ${SYMBOL}${C_RESET} "
else
    PS1="${C_AZUL}|\u${C_LBLU}@\h${C_AZUL} ${C_RESET}${C_BOLD}\W${C_AZUL} ${SYMBOL}${C_RESET} "
fi

# Clean up variables
unset C_AZUL C_LBLU C_RESET C_ROJO

# 5. Essential Aliases
alias ls='ls --color=auto'
alias grep='grep --color=auto'
alias cp='cp -i'
alias df='df -h'
alias free='free -m'
alias more='less'

# 6. Personal Aliases
alias qinit="qtile start -b wayland"
alias dotfiles='git -C "$HOME/.dotfiles"'
alias oc="opencode"
alias cc="claude"
complete -cf sudo

# Hermes tab completion
[ -r ~/.scripts/completions/hermes.bash ] && . ~/.scripts/completions/hermes.bash
[ -r ~/.scripts/completions/ariadne.bash ] && . ~/.scripts/completions/ariadne.bash
[ -r ~/.software/wyspr/completions/wyspr.bash ] && . ~/.software/wyspr/completions/wyspr.bash

PERL5LIB="$HOME/perl5/lib/perl5${PERL5LIB:+:${PERL5LIB}}"; export PERL5LIB;
PERL_LOCAL_LIB_ROOT="$HOME/perl5${PERL_LOCAL_LIB_ROOT:+:${PERL_LOCAL_LIB_ROOT}}"; export PERL_LOCAL_LIB_ROOT;
PERL_MB_OPT="--install_base \"$HOME/perl5\""; export PERL_MB_OPT;
PERL_MM_OPT="INSTALL_BASE=$HOME/perl5"; export PERL_MM_OPT;
