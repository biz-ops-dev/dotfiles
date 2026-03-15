autoload -Uz add-zsh-hook
autoload -Uz vcs_info
autoload -U colors && colors

zstyle ':vcs_info:*' enable git
zstyle ':vcs_info:git:*' formats ' (%b)'

setopt PROMPT_SUBST

update_prompt_vcs() {
  vcs_info
}

add-zsh-hook precmd update_prompt_vcs

# prompt with color

PROMPT='%F{242}%D{%b-%d %H:%M}%f %F{39}%~%f%F{220}${vcs_info_msg_0_}%f
%# '
