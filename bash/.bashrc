umask 022

alias ls='ls -v --color=auto --group-directories-first'
alias la='ls -A'
alias ll='ls -l'
alias lla='ls -lA'

alias vi='nvim'
alias vim='nvim'
alias nv='nvim'
alias snvim='sudo -E nvim'

alias gitstat='git status'
alias gitlog='git log'
alias gitgrph='git log --graph'
alias gitlogsimpl='git log --oneline'
alias gitgrphsimpl='git log --graph --oneline'

alias bat='bat --style=full --pager="less -RF"'
alias iless='iconv -f CP949 -t UTF-8 | less'
alias stow='stow -d ~/dotfiles/ -t ~/'
alias y='yazi'

test "$TERM" = 'linux' && export LANG='' || export LANG='C.UTF-8'
test "$DISPLAY" = 'needs-to-be-defined' && export DISPLAY='localhost:0.0'
test -c /dev/kmsg && COLOR='\[\033[1;32m\]' || COLOR='\[\033[1;33m\]'
test -x /usr/bin/dircolors && eval $(/usr/bin/dircolors -b)

export EDITOR="nvim"
export LESS="-Ri --mouse --use-color --wordwrap"

PATH="$HOME/bin:$HOME/.local/bin:/usr/local/sbin:/usr/sbin:$PATH"
export PATH=$(echo -n $PATH | awk -vRS=: '{if(!a[$0]++){printf("%s%s",!n++?"":":",$0)}}')
export PS1="\[\e]0;\u@\h: \w\a\]$COLOR\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]\$ "
export JUPYTER_CONFIG_DIR="$HOME/.jupyter"

if [ -f "$HOME/.cargo/env" ]
then
	source "$HOME/.cargo/env"
fi

if [ -x "/usr/bin/cygpath.exe" -a "$LOCALAPPDATA" ]
then
	for d in $(cygpath $LOCALAPPDATA)/Python/[^_]*
	do
		test -d "$d" && PATH="$d:$PATH"
		test -d "$d/Scripts" && PATH="$d/Scripts:$PATH"
	done
fi

source "$HOME/.config/bash/bash-fzf-integration"
source "$HOME/.config/broot/launcher/bash/br"

fastfetch


source /home/eunsahng/.config/broot/launcher/bash/br
