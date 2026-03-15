# .zshrc for interactive shells

# System dot files move to system folder

#PROMPT='%D{%m-%d %H:%M} %~
#%# '


#Input exports aliases and functions
for file in \
  "$HOME/dotfiles/zsh/exports.zsh" \
  "$HOME/dotfiles/zsh/aliases.zsh" \
  "$HOME/dotfiles/zsh/named-directories.zsh" \
  "$HOME/dotfiles/zsh/prompt.zsh" \
  "$HOME/dotfiles/zsh/functions.zsh"
do
  [ -f "$file" ] && source "$file"
done

[ -f "$HOME/.machine.local.zsh" ] && source "$HOME/.machine.local.zsh"

# source from exports
#source "$HOME/dotfiles/zsh/exports.zsh"

#Alias in this context used to point to redirect commands

#export PATH="/Users/alexandercarnevale/code-my-github-repos/cl-tools:$PATH"




# this alias retired on December 11 2024: alias p=~/.pyenv/versions/3.12.4/bin/python



# git focused redirect


# gpt provided both july 15
# issue qith py 12.4 homebrew insatlled for macnotesapp
# Add pyenv to PATH





# There are many other ways to customize your shell:
# - Set variables
# - Add locations to $PATH variable (or $path array)
# - Create aliases
# - Customize the prompt 
# - Write handy functions
# - Change ZSH options
# - Adjust history functionality



# - Improve line editor (completions, menu, navigation, etc.)
# - Use ZSH plugins
# - Change key bindings
# - Add "styles" for completions & more

#Set a path location
#PATH=~/scripts/:$PATH


