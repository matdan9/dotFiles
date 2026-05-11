export CLICOLOR=1

# TIRED OF LOOKING UP COLORS
RESET="\[\e[0m\]"
DEF="\[\e[39m\]"
BLACK="\[\e[30m\]"
BRIGHT_BLACK="\[\e[90m\]"
RED="\[\e[31m\]"
GREEN="\[\e[32m\]"
YELLOW="\[\e[33m\]"
BLUE="\[\e[34m\]"
MAGENTA="\[\e[35m\]"
CYAN="\[\e[36m\]"
WHITE="\[\e[37m\]"
BRIGHT_WHITE="\[\e[97m\]"
DARK_GREY="\[\e[90m\]"
LIGHT_RED="\[\e[91m\]"
LIGHT_GREEN="\[\e[92m\]"
LIGHT_YELLOW="\[\e[93m\]"
BOLD="\[\e[1m\]"
DARK=$BRIGHT_BLACK

# CUSTOM PROMPT
__ps1() {
	local E="$?"
	export PS1=""
	if [ "$E" = "0" ]; then
		PS1+="${GREEN}√${DARK} "
	else
		PS1+="${RED}?${E}${DARK} "
	fi
	branch="$(git branch --show-current 2> /dev/null)"
	if [ "$branch" != "" ]; then
		PS1+="(${YELLOW} ${branch}${DARK}) "
	fi
	PS1+="${BOLD}${DARK}${PWD#"${PWD%/*/*}/"} "
	PS1+="${RESET}\$ -> "
}
PROMPT_COMMAND="__ps1"

# ENV VARIABLE
if [ -z ${MATDAN_ENV_IS_SETUP} ]; then
	echo "Setting up PATH, XDG_DATA_HOME"
	export MATDAN_ENV_IS_SETUP="TRUE"
	export PATH="/usr/local/bin:${PATH}:${HOME}/go/bin:${HOME}/.local/bin:${HOME}/.cargo/bin"
fi
export TERM=xterm-256color
export VISUAL="nvim"
export EDITOR="nvim"
export TERMINAL="alacritty"
export CMAKE_EXPORT_COMPILE_COMMANDS=1 # makes sure cmake always exports compile commands for clangd
export CMAKE_COLOR_DIAGNOSTICS="ON" # enables colored diagnostics in cmake
export GITLAB_HOST="http://gitlab.office.transtech.com"

# ALIASES
alias gitlen="git ls-files | xargs wc -l"
alias ls="ls --color -h"
alias vi="vim"
alias less="less -R"
alias grep="grep --color=always -n"
alias nv="nvim"
alias ambient="mpv https://www.youtube.com/watch?v=nRe3xFeyhVY&t=2049s"
alias idf=". ~/build/esp-idf/export.sh"
alias idf51=". ~/build/esp-idf51/export.sh"
alias idf511=". ~/build/esp-idf-v5.1.1/export.sh"
alias stmgdbserv="ST-LINK_gdbserver -d -s -v -t -cp /opt/stm32cubeclt/STM32CubeProgrammer/bin/ -m 1 -g"
alias oocd="openocd -f interface/stlink.cfg -f target/stm32f7x.cfg"
alias sharepoint="kinit mdgariepy@OFFICE.TRANSTECH.COM && sudo KRB5CCNAME=FILE:/tmp/krb5cc_1000 mount -t cifs //fileserver.office.transtech.com/share /home/matdan/shared -o sec=krb5,cruid=1000,uid=1000"

# USE VIM KEYBINDS
set -o vi

# MACOS SETUP
if [ "$(uname)" = "Darwin" ]
then
	export BASH_SILENCE_DEPRECATION_WARNING=1
	alias cloud="cd $HOME/Library/Mobile\ Documents/com\~apple\~CloudDocs"
	export SHELL="/usr/local/bin/bash"

	[[ -r "$(brew --prefix)/etc/profile.d/bash_completion.sh" ]] && . "$(brew --prefix)/etc/profile.d/bash_completion.sh"
	eval "$(/usr/libexec/path_helper)"
fi

# Load Angular CLI autocompletion.
if command -v ng &> /dev/null
then
	source <(ng completion script)
fi

export JAVA_HOME=/usr/lib/jvm/default
###-begin-opencode-completions-###
#
# yargs command completion script
#
# Installation: opencode completion >> ~/.bashrc
#    or opencode completion >> ~/.bash_profile on OSX.
#
_opencode_yargs_completions()
{
    local cur_word args type_list

    cur_word="${COMP_WORDS[COMP_CWORD]}"
    args=("${COMP_WORDS[@]}")

    # ask yargs to generate completions.
    # see https://stackoverflow.com/a/40944195/7080036 for the spaces-handling awk
    mapfile -t type_list < <(opencode --get-yargs-completions "${args[@]}")
    mapfile -t COMPREPLY < <(compgen -W "$( printf '%q ' "${type_list[@]}" )" -- "${cur_word}" |
        awk '/ / { print "\""$0"\"" } /^[^ ]+$/ { print $0 }')

    # if no match was found, fall back to filename completion
    if [ ${#COMPREPLY[@]} -eq 0 ]; then
      COMPREPLY=()
    fi

    return 0
}
complete -o bashdefault -o default -F _opencode_yargs_completions opencode
###-end-opencode-completions-###

