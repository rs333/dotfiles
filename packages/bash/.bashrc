#
# ~/.bashrc
#
#
FLUTTER_DIR="$HOME/.local/flutter/bin"
if [[ ":$PATH:" != *":$FLUTTER_DIR"* ]]; then
	export PATH=$PATH:$FLUTTER_DIR
fi

CARGO_DIR="$HOME/.cargo/bin"
if [[ ":$PATH:" != *":$CARGO_DIR"* ]]; then
	export PATH=$PATH:$CARGO_DIR
fi

export CHROME_EXECUTABLE="/usr/bin/firefox"
	


# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
alias vi='nvim'
PS1='[\u@\h \W]\$ '

# annotated by dave eddy (@yousuckatprogramming)
# explained - https://youtu.be/D0sG2fj0G4Y
# borrowed heavily from https://grml.org

NORMAL=$'\e[0m\e[38;2;170;170;170m'

# Begin blinking text mode (Not actually blinking)
export LESS_TERMCAP_mb=$'\e[4;1;36m'

# Begin bold text mode
export LESS_TERMCAP_md=$'\e[38;2;100;154;242m'

# End all special formatting
export LESS_TERMCAP_me=${NORMAL}

# End standout mode
export LESS_TERMCAP_se=$NORMAL

# Begin standout mode
export LESS_TERMCAP_so=$'\e[48;2;181;166;124m\e[38;2;0;0;0m'

# End underline mode
export LESS_TERMCAP_ue=$NORMAL

# Begin underline mode
export LESS_TERMCAP_us=$'\e[4;1;32m\e[38;2;181;166;124m'

# Begin reverse-video mode
export LESS_TERMCAP_mr=$'\e[7m'

# Begin dim/half-bright mode
export LESS_TERMCAP_mh=$'\e[2m'

# Begin subscript mode
export LESS_TERMCAP_ZN=$'\e[74m'

# End subscript mode
export LESS_TERMCAP_ZV=$'\e[75m'

# Begin superscript mode
export LESS_TERMCAP_ZO=$'\e[73m'

# End superscript mode
export LESS_TERMCAP_ZW=$'\e[75m'

# Finally wire up `man` to use `less`
# this is usually the default but let's just be sure
export MANPAGER='less -X'
alias less='less -X'
export LESS="-j5 $LESS"
