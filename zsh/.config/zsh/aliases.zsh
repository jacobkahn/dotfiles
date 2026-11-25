alias ..="cd .."
alias ...="cd ../.."
alias ....="cd ../../.."
alias .....="cd ../../../.."

alias d="cd ~/Documents/Dropbox"
alias dl="cd ~/Downloads"
alias dt="cd ~/Desktop"
alias p='cd $PROJECTS'

alias chrome='/Applications/Google\ Chrome.app/Contents/MacOS/Google\ Chrome'
alias canary='/Applications/Google\ Chrome\ Canary.app/Contents/MacOS/Google\ Chrome\ Canary'

alias e='emacs -nw'

alias gac='git add -A && git commit -m'
alias gs='git status -sb'
alias gd='git diff --color | sed "s/^\([^-+ ]*\)[-+ ]/\\1/" | less -r'
alias glog="git log --graph --pretty=format:'%Cred%h%Creset %an: %s - %Creset %C(yellow)%d%Creset %Cgreen(%cr)%Creset' --abbrev-commit --date=relative"

# Attach to (or create) a tmux session on a remote host
mosh-dev() {
  mosh "$1" -- tmux new-session -A -s main
}

alias path='print -l $path'
alias reload='exec zsh'
alias dotfiles="$EDITOR $DOTFILES"
