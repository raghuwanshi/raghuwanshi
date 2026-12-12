##################
## Aliases      ##
##################

## I know that it is not possible to remember all these aliases.
## But then this file can be used as a reference for usefull commands/options.

########## Generic ############
alias wthr='curl wttr.in/mysore?format="%l\nSunset:+%s,+Moon:+%m%M\nWeather:+%c%t+(Feels+like:%f)"'
weather(){
	curl v2.wttr.in/${1:-}
}
mkd(){
	mkdir -p "$1" && cd "$1"
}

############ Git ##############
# Instead of -l putting -g will hide user name because group info is not there on windows.
alias ll='ls -g -A -h'
alias gui=gitui

alias gt='git log --oneline --decorate --graph --color=auto --exclude=refs/stash'
alias gta='gt --all'
alias gto='gt origin'
alias gtao='gta origin'
alias gt10='gt -10'
alias gta10='gta -10'
alias gto10='gto -10'
alias gtao10='gtao -10'

# Below, we should use TAB as separator but terminals replace that with spaces. Use "gltc" workaround.
alias glt='git log --format="%C(auto)%h%x09%s%(decorate:prefix=%x09(,tag=tag=)" --color=auto --decorate-refs=refs/tags/'
alias gl='git log --format="%C(auto)%h: %s%(decorate:prefix=%x09(,tag=tag=)" --color=auto --decorate-refs=refs/tags/'
alias gla='git log --format="%C(auto)%h:%cs: %s%(decorate:prefix=%x09(,tag=tag=)" --color=auto --decorate-refs=refs/tags/'
alias gl10='gl -10'
alias gltc='(pwd;glt -10) | sed "s/: /\t/g" | tee /dev/stderr | clip' # Git Log Tab Clip
alias gsl='git shortlog --group=trailer:Commit-Type'
#git shortlog $(git describe | cut -d'-' -f1)..HEAD
alias glog='git log --stat --show-signature'
alias glog1='glog -1'
alias gl1tc='git log --stat -1 | tee /dev/stderr | clip'

alias gs='git status --short --branch'
alias gst='git status --column=always --show-stash'

alias gsh='git stash'
alias gshl='gsh list -1 --date=short --format="%C(auto,yellow)%gd%C(auto):%C(auto,green) %s";gsh list --skip=1 --format="%C(auto,yellow)%gd%C(auto): %s"'

alias gau='git add --update'
alias gap='git add --patch'
alias gai='git add --interactive'
alias gc='git commit --gpg-sign'
alias gcam='gc --amend' # git commit amend with updated message.
alias gca='gcam --no-edit' # git commit amend with old message.
alias gcb='gc --trailer=Commit-Type:Bugfix' # git commit for a bugfix.
alias gcf='gc --trailer=Commit-Type:Feature' # git commit for a Feature.
alias gpre='git pull --rebase --gpg-sign'
alias gclone='git clone --recurse-submodules'
alias smu='git submodule update --init --recursive'
alias smur='smu --remote --rebase'
alias gpush='git push --follow-tags --recurse-submodules=on-demand'
alias gpushu='gpush --set-upstream'

alias gcli='git clean -i' # Git CLean Interactive
alias gdif='git diff --ignore-all-space --ignore-blank-lines'
alias gdiff='gdif --word-diff=porcelain'

alias gmvbr='git branch --force' # Git-Move-Branch <branch> <commit>
alias ignore-ls='git ls-files -v | grep '^[[:lower:]]' | cut -d" " -f2'
alias ignore-set='git update-index --assume-unchanged'
alias ignore-not='git update-index --no-assume-unchanged'

##################
## Git Flags    ##
##################
export set GIT_PS1_SHOWCOLORHINTS="" # Setting this true disrupts custom colours.
export set GIT_PS1_HIDE_IF_PWD_IGNORED="true"
export set GIT_PS1_SHOWUNTRACKEDFILES="true"
export set GIT_PS1_SHOWDIRTYSTATE="true"
export set GIT_PS1_SHOWSTASHSTATE="true"
export set GIT_PS1_SHOWCONFLICTSTATE="yes"

export set GIT_PS1_STATESEPARATOR="|"
export set GIT_PS1_DESCRIBE_STYLE="branch"
export set GIT_PS1_SHOWUPSTREAM="verbose name git"

##################
## Git Prompt   ##
##################
# Following escape sequences are referenced from:
# https://en.wikipedia.org/wiki/ANSI_escape_code#3-bit_and_4-bit
# Use "Cascadia Mono PL" font.
set x=$PS1
PS1='\[\e[1000C\e[23D\]'		# Move cursor 1000 right (edge of the window) and 21 back.
PS1="$PS1"'\[\e[35m\]'			# Megenta foreground incline.
PS1="$PS1"'\[\e[1;32;45m\]'		# Bright green foreground with megenta background.
PS1="$PS1"'\D{%I:%M:%S %p}'		# Time in hh:mm:ss AM/PM format.
PS1="$PS1"'\[\e[22;33m\]'		# Normal yellow foreground incline.
PS1="$PS1"'\[\e[30;43m\]\d'		# Black foreground with yellow background date and boundary glyph.
PS1="$PS1"'\[\e[0m\] \r\n'		# Reset colours, cursor return and new line.
PS1="$PS1"'\[\e]0;Git Bash\a\]'		# Some apps like npm, change the title. (note ] instead of [)
PS1="$PS1"'\[\e[22;31;40m\]'		# Normal black foreground incline.
PS1="$PS1"'\[\e[33;40m\]'		# Red foreground black background and boundary glyph..
PS1="$PS1"'\[\e[33m\]Ashutosh@\h'	# Name @ Host
PS1="$PS1"'\[\e[30;45m\]'		# Black (arrow) with megenta background for next arrow.
PS1="$PS1"'`__git_ps1 "'		# If current folder is Git repo.
	PS1="$PS1"'\[\e[46m\]'		# Black (arrow) with cyan background.
	PS1="$PS1"''			# Arrow from the right side of the name.
	PS1="$PS1"'\[\e[1;37m\]'	# Bright white forground.
	PS1="$PS1"''			# Branch symbol.
	PS1="$PS1"'\[\e[22;30m\]'	# Normal black foreground.
	PS1="$PS1"'%s'			# Git branch status.
	PS1="$PS1"'\[\e[45;36m\]'	# Cyan forground with megenta background for next arrow.
	PS1="$PS1"'"`'			# Git Repo info finished.
PS1="$PS1"''				# Depending on git repo or not this can be first or second arrow.
PS1="$PS1"'\[\e[1;33;45m\]'		# Bright yellow foreground with megenta background.
PS1="$PS1"'\w'				# Working directory.
PS1="$PS1"'\[\e[0m\]'			# Reset everything to default (specially background before new line)
PS1="$PS1"'\[\e[35m\]'			# Megenta foreground for last arrow.
PS1="$PS1"'\n'				# Arrow followed by new line.
PS1="$PS1"'\[\e[1;31m\]'		# Bright red foreground left fire.
PS1="$PS1"'\[\e[33;41m\]'		# Bright yellow foreground with red background.
PS1="$PS1"'$(if [ $SHLVL -gt 1 ]; then echo "BASH$SHLVL>"; fi)\#'				# Fire for commands.
PS1="$PS1"'\[\e[0;1;31m\]'		# Default background with bright red foreground right fire.
PS1="$PS1"'\[\e[6;34m\]'		# Blinking blue foreground.
PS1="$PS1"'⟫'				# Prompt.
PS1="$PS1"'\[\e[0m\]'			# Reset everything (styles) to default.

export set PS1				# Export the prompt for sub-shells
export set PS2='\[\e[22;33m\]'"$PS2"'\[\e[0m\]' # Let's make secondary prompt yellow for better visibility.

#Weather Info
#wthr

# Fonts not compatible for weathers
#curl wttr.in?format="%l\nSunset:+%s,+Moon:+%m%M\nWeather:+%c%t+(Feels+like:%f)"

# Load Angular CLI autocompletion for interactive shells.
#if [[ $- == *i* ]]; then
#  source <(ng completion script)
#fi
