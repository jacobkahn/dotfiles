# Dotfiles

My dotfiles for macOS and Linux, linked with [GNU Stow](https://www.gnu.org/software/stow/).

```
git clone https://github.com/jacobkahn/dotfiles.git ~/.dotfiles
~/.dotfiles/install [--no-deps] [--personal] [--overlay DIR] [--reset]
```

`install` is safe to re-run. It installs packages (Homebrew on macOS, apt on
Linux), sets macOS defaults, and links configs. `--no-deps` skips packages.

## Layers
The core is installed everywhere. Layers add to it:

- **personal/**: personal machines only.
- **overlays**: layers kept outside this repo, e.g. a private work repo,
  added with `--overlay DIR`.

A layer is a directory that can contain:

- `Brewfile`, `Aptfile`: packages.
- `Brewfile.skip`, `Aptfile.skip`: Brewfile or Aptfile entries not to
  install, e.g. ones another package manager provides.
- `setup`: an executable run after packages are installed.
- `home/`: files linked into `$HOME`, e.g. `home/.config/zsh/work.zsh`.

Layer flags add to those saved in `~/.config/dotfiles/layers`; `--reset`
clears them.

## Layout
- **zsh/, git/, tmux/, emacs/, clang-format/**: Stow packages, each
  mirroring `$HOME`. New packages go in `PACKAGES` in `install`.
- **zsh/.config/zsh/**: `zshrc`, plus every `*.zsh` next to it.
- **Brewfile**, **Aptfile**: core packages.

## Local Files
Untracked and machine-specific; work-specific config goes here, not in
this repo.

- `~/.zshrc`: sources the shared config; add settings below it.
- `~/.gitconfig.local`: git identity, signing key, credential helper.
- `~/.tmux.local.conf`: tmux overrides.
