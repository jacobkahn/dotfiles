# Easier navigation: .., ..., ...., .....
alias ..="cd .."
alias ...="cd ../.."
alias ....="cd ../../.."
alias .....="cd ../../../.."

##### Shortcuts #####
# Navigation
alias d="cd ~/Documents/Dropbox"
alias dl="cd ~/Downloads"
alias dt="cd ~/Desktop"
alias p='cd $PROJECTS'

# Chrome
alias chrome='/Applications/Google\ Chrome.app/Contents/MacOS/Google\ Chrome'
alias canary='/Applications/Google\ Chrome\ Canary.app/Contents/MacOS/Google\ Chrome\ Canary'

# Editors
alias e='emacs -nw'

##### Git #####
alias gac='git add -A && git commit -m'
alias gs='git status -sb'
alias gd='git diff --color | sed "s/^\([^-+ ]*\)[-+ ]/\\1/" | less -r'
alias glog="git log --graph --pretty=format:'%Cred%h%Creset %an: %s - %Creset %C(yellow)%d%Creset %Cgreen(%cr)%Creset' --abbrev-commit --date=relative"

##### Remote #####
# Attach to (or create) a persistent tmux session on a remote host
mosh-dev() {
  mosh "$1" -- tmux new-session -A -s main
}

##### Utilities #####
# Print each PATH entry on a separate line
alias path='print -l $path'

# Restart the shell with a fresh config
alias reload='exec zsh'

# Modify my dotfiles in my editor
alias dotfiles="$EDITOR $DOTFILES"
