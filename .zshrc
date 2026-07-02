# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

export ZSH_THEME="agnoster"
export DEFAULT_USER=$USER

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(git zsh-autosuggestions zsh-syntax-highlighting)

source $ZSH/oh-my-zsh.sh

alias f='~/.config/scripts/sessionizer.sh'
alias vim='nvim'
alias cd=z

# Env Variables
export EDITOR=nvim
export GOPATH="/home/michael/go/bin"

path+=('/home/michael/.local/bin')
path+=('/home/michael/.cargo/bin')
path+=('/snap/bin')
path+=('/home/michael/go/bin')

export WINDOWS_HOME="/mnt/c/Users/mthoma1"
alias gpg='"/mnt/c/Program Files/GnuPG/bin/gpg.exe"'
export GPG_TTY=$(tty)

alias note=~/repos/note/run.sh

eval "$(zoxide init zsh)"
eval "$(direnv hook zsh)"

autoload -Uz edit-command-line
zle -N edit-command-line

edit-command-line-vim() {
  local VISUAL=vim
  local EDITOR=vim
  zle edit-command-line
}
zle -N edit-command-line-vim
bindkey '^X^E' edit-command-line-vim

# alias 'git branch'='git checkout $(git branch | fzf | sed "s/[* ]//g")'
