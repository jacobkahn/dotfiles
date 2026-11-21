# Homebrew (Apple silicon, Intel macOS, Linux)
() {
  local brew
  for brew in /opt/homebrew/bin/brew /usr/local/bin/brew /home/linuxbrew/.linuxbrew/bin/brew; do
    if [[ -x $brew ]]; then
      eval "$($brew shellenv)"
      return
    fi
  done
}

typeset -U path
path=($HOME/.local/bin $HOME/.cargo/bin(N/) $path)

export LANG=${LANG:-en_US.UTF-8}
