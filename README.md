# dotfiles

My dotfiles for macOS and Linux, linked with [GNU Stow](https://www.gnu.org/software/stow/).

```
git clone https://github.com/jacobkahn/dotfiles.git ~/.dotfiles
~/.dotfiles/install [--no-deps] [--ml] [--personal]
```

`install` is safe to re-run. On macOS it installs Homebrew, the `Brewfile`
(plus `Brewfile.ml` / `Brewfile.personal` with `--ml` / `--personal`), and
macOS defaults; on Linux, the `Aptfile`s via apt. Then it links configs.
`--no-deps` skips all package installs.

## layout
- **zsh/, git/, tmux/, emacs/, clang-format/**: Stow packages, each
  mirroring `$HOME`. New packages go in `PACKAGES` in `install`.
- **zsh/.config/zsh/**: `zshrc`, plus every `*.zsh` next to it.
- **vscode/settings.json**: linked to VS Code's per-OS settings location.

## local files
Untracked and machine-specific; work-specific config goes here, not in
this repo.

- `~/.zshrc`: sources the shared config; add settings below it.
- `~/.gitconfig.local`: git identity and credential helper.
- `~/.tmux.local.conf`: tmux overrides.
