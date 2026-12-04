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
- **zsh/, git/, tmux/, emacs/, clang-format/, libedit/**: Stow packages,
  each mirroring `$HOME`. New packages go in `PACKAGES` in `install`.
- **zsh/.config/zsh/**: `zshrc`, plus every `*.zsh` next to it.
- **iterm/**: an iTerm profile (macOS): left Option as Meta, and iTerm's
  default colors (Regular), always in their dark variant.
  `install` makes it the default when iTerm isn't running.
- **macos/**: macOS defaults, and Caps Lock as Control on every keyboard.
- **Brewfile**, **Aptfile**: core packages.

## Keys
Caps Lock is Control, and iTerm's left Option is Alt (Meta).

- **Move by word**: Ctrl+arrows or Alt+B/F in zsh, Emacs, and libedit
  programs (e.g. sqlite3). Alt+arrows also work outside tmux. In Emacs,
  Ctrl+Up/Down move by paragraph and Shift selects.
- **tmux**: the prefix is Ctrl+Q (press it twice to send Ctrl+Q to the
  program). Alt+arrows or prefix + arrows switch panes, prefix +
  Shift+Left/Right switch windows, and prefix + h/v split.
- **macOS**: `install` turns off the Ctrl+arrow shortcuts (Mission Control,
  Spaces) and Ctrl+Space (input source), so they reach the terminal.

## Extension Points
Layers add config by linking files into these locations (via `home/`), which
the core loads after its own:

- `~/.config/zsh/*.zsh`: sourced alphabetically after the core aliases.
  These can redefine core functions such as `_git_prompt` (the prompt's VCS
  segment).
- `~/.config/tmux/conf.d/*.conf`
- `~/.emacs.d/init.d/*.el`
- `~/.config/git/layer.gitconfig`: loaded after `~/.gitconfig.local`, so
  conditional rules (`includeIf`, e.g. an identity per directory) can
  refine that machine's defaults. Override one repo with `git config` in it.

Machine-specific config goes in untracked local files. Except for git
(above), these override layers:

- `~/.zshrc`: sources the shared config; add settings below it.
- `~/.gitconfig.local`: git identity, signing key, credential helper.
- `~/.tmux.local.conf`: tmux overrides.
