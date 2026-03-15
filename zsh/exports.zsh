# uv / local user binaries
## This is where python is installed by UV
export PATH="$HOME/.local/bin:$PATH"

# export PATH="$PATH/Users/alexandercarnevale/code-my-github-repos/cl-tools$PATH"

export HISTFILE=~/.zsh_history
export HISTSIZE=1000000
setopt INC_APPEND_HISTORY
export HISTTIMEFORMAT="%A %B %d – %r "
setopt HIST_IGNORE_ALL_DUPS
setopt EXTENDED_HISTORY


export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

