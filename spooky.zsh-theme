#!/usr/bin/env zsh
#----------------------------------------
# SPOOKY
# A dracula based Theme for ZSH
# [A]: 0x17
# [M]: post@nerdbude.com
# [M]: https://corteximplant.com/@0x17
# [W]: https://nerdbude.com
#----------------------------------------

# GIT STATUS
git_prompt_info() {
    if git rev-parse --is-inside-work-tree &>/dev/null; then
        local branch
        branch=$(git symbolic-ref HEAD 2>/dev/null)
        branch="${branch#refs/heads/}"  

	if [[ -n "$(git status --porcelain)" ]]; then
#            echo "%{$(tput bold)%}%F{red}$branch%f%{$(tput sgr0)%}"
            echo "%{$(tput bold)%}%F{blue}$branch%f %F{red}%f%{$(tput sgr0)%}"
        else
#            echo "%{$(tput bold)%}%F{green}$branch%f%{$(tput sgr0)%}"
		    echo "%{$(tput bold)%}%F{blue}$branch%F %F{green}%f%{$(tput sgr0)%}"
        fi

    fi
}

ssh_indicator() {
		if [[ -n "$SSH_CLIENT" || -n "$SSH_TTY" ]]; then
				echo "%F{yellow}▲ %m%f%F{blue}|%f"
		fi
}

# CUSTOM PROMT
set_prompt() {

		local ICO
		if [[ "$USER" == "root" ]]; then
				ICO="%{$(tput bold)%}%F{red} %f%{$(tput sgr0)%}"
		else 
				ICO="%{$(tput bold)%}%F{blue} %f%{$(tput sgr0)%}"
		fi

		local ssh_status=$(ssh_indicator)
		local git_info
		git_info=$(git_prompt_info)

		local git_status=""
		if [[ -n $git_info ]]; then
				git_status="%{$(tput bold)%}%F{blue}|[%f$(git_prompt_info)%F{blue}]%f%{$(tput sgr0)%}"
		fi

		local ns1="%{$(tput bold)%}%F{blue}[%f%{$(tput sgr0)%}"
		local ns2="%{$(tput bold)%}%F{blue}]%f%{$(tput sgr0)%}"
		local ns3="%{$(tput bold)%}%F{blue}%f%{$(tput sgr0)%}"
		
		local user_host="%F{green}%n%f" 
		local cwd="%F{magenta}$(basename $PWD)%f" 
		local time="%F{magenta}$(date +%H:%M)%f"

		PROMPT="$ICO$ns1$cwd$ns2$git_status$ns3 "
		RPROMPT="%F{blue}%{$(tput bold)%}[%f$ssh_status$user_host%F{blue}|%f$time%F{blue}]%f%{$(tput sgr0)%}"
}

# git_prompt_info()
ZSH_THEME_GIT_PROMPT_PREFIX="at %{$fg[blue]%} "
ZSH_THEME_GIT_PROMPT_SUFFIX="%{$reset_color%}"
ZSH_THEME_GIT_PROMPT_DIRTY=""
ZSH_THEME_GIT_PROMPT_CLEAN="%{$fg_bold[green]%} "

# git_prompt_status()
ZSH_THEME_GIT_PROMPT_ADDED="%{$fg_bold[green]%}+"
ZSH_THEME_GIT_PROMPT_MODIFIED="%{$fg_bold[yellow]%}!"
ZSH_THEME_GIT_PROMPT_DELETED="%{$fg_bold[red]%}-"
ZSH_THEME_GIT_PROMPT_RENAMED="%{$fg_bold[magenta]%}>"
ZSH_THEME_GIT_PROMPT_UNMERGED="%{$fg_bold[yellow]%}#"
ZSH_THEME_GIT_PROMPT_UNTRACKED="%{$fg_bold[cyan]%}?"

# git_prompt_ahead()
ZSH_THEME_GIT_PROMPT_AHEAD=" %{$fg_bold[white]%}^"

set_prompt
git_prompt_info
autoload -U add-zsh-hook
add-zsh-hook chpwd set_prompt
