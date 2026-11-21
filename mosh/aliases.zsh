# Attach to (or create) a persistent tmux session on a remote host
mosh-dev() {
  mosh "$1" -- tmux new-session -A -s main
}
