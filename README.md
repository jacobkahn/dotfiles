# dotfiles

My dotfiles, for macOS and Linux, managed with [GNU Stow](https://www.gnu.org/software/stow/).

## install
```
git clone https://github.com/jacobkahn/dotfiles.git ~/.dotfiles
~/.dotfiles/install
```

`install` is safe to re-run. On macOS it installs Homebrew, everything in the
`Brewfile`, and sets macOS defaults; everywhere it installs Oh My Zsh, links
configs, and writes local files. Pass `--no-deps` to skip package installs,
e.g. on a machine where you can't or don't want to install software.

If `stow` isn't available, `install` falls back to plain symlinks.

## layout
- **zsh/, git/, tmux/, emacs/, clang-format/**: Stow packages. Each mirrors
  `$HOME`, e.g. `tmux/.config/tmux/tmux.conf` is linked to
  `~/.config/tmux/tmux.conf`. To add a config, put it in a package at its
  path relative to `$HOME`, and add new packages to `PACKAGES` in `install`.
- **zsh/.config/zsh/**: `zshrc` is the main shell config; every `*.zsh` file
  next to it is sourced after Oh My Zsh.
- **vscode/settings.json**: linked to VS Code's per-OS settings location.
- **Brewfile**: Homebrew packages and apps (macOS).
- **macos/**: macOS defaults.

## machine-specific config
These local files are never tracked. Keep anything work-specific in them,
not in this repo.

- `~/.zshrc`: a stub written by `install` that sources the shared config.
  Add machine-specific settings below that line; tool installers (`conda
  init`, etc.) append here too.
- `~/.gitconfig.local`: git identity and credential helper. `install` prompts
  for it on first run.
- `~/.tmux.local.conf`: tmux overrides.
