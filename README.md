# dotfiles

My dotfiles for macOS and Linux, linked with [GNU Stow](https://www.gnu.org/software/stow/).

```
git clone https://github.com/jacobkahn/dotfiles.git ~/.dotfiles
~/.dotfiles/install [--no-deps] [--ml] [--personal]
```

`install` is safe to re-run. It installs packages (Homebrew on macOS, apt on
Linux), sets macOS defaults, and links configs. `--no-deps` skips packages.

## layers
The core is installed everywhere. Layers add to it:

- **ml/**: ML dev tools.
- **personal/**: personal machines only.

A layer directory can hold a `Brewfile`, an `Aptfile`, and configs to link.
Layer flags are saved to `~/.config/dotfiles/layers` and reused when none
are passed.

## layout
- **zsh/, git/, tmux/, emacs/, clang-format/**: Stow packages, each
  mirroring `$HOME`. New packages go in `PACKAGES` in `install`.
- **zsh/.config/zsh/**: `zshrc`, plus every `*.zsh` next to it.
- **Brewfile**, **Aptfile**: core packages.

## local files
Untracked and machine-specific; work-specific config goes here, not in
this repo.

- `~/.zshrc`: sources the shared config; add settings below it.
- `~/.gitconfig.local`: git identity, signing key, credential helper.
- `~/.tmux.local.conf`: tmux overrides.
