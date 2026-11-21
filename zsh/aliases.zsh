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
alias p="$PROJECTS"

# Chrome
alias chrome='/Applications/Google\ Chrome.app/Contents/MacOS/Google\ Chrome'
alias canary='/Applications/Google\ Chrome\ Canary.app/Contents/MacOS/Google\ Chrome\ Canary'

# Editors
alias e='emacs -nw'

##### Utilities #####
# Print each PATH entry on a separate line
alias path='print -l $path'

# Restart the shell with a fresh config
alias reload='exec zsh'

# Modify my dotfiles in my editor
alias dotfiles="$EDITOR $DOTFILES"
