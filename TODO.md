# TODO

Proposed changes to triage. Ordered by impact within each section.

## Done on this branch

- **`Aptfile.skip`, matching `Brewfile.skip`:** layers can drop core apt
  entries, e.g. a core package that conflicts with one already installed
  (`emacs-nox` replacing a GUI Emacs), or tools a layer doesn't want. This
  also fixes inline comments in `Aptfile`, since lines are read with
  `read -r pkg _`.
- **Git layer include:** `git/.config/git/config` includes
  `~/.config/git/layer.gitconfig` after `~/.gitconfig.local`, so a layer can
  ship git settings such as `includeIf` identities chosen by remote URL. Git
  skips missing include files.

## Bugs

1. **Fallback links break later stow runs.** Without stow, `install` makes
   absolute symlinks. Once stow is installed, it treats them as "not owned by
   stow", so `install` aborts.
   - Option A: make the fallback links relative (`ln -sr`).
   - Option B: if `stow` is missing, install it (or stop with a hint) even with
     `--no-deps`.
2. **The login-shell check reads `$SHELL`,** which is inherited, so it's wrong
   in non-login contexts such as IDE terminals, agents, or `sudo -s`.
   - Read the real login shell: `getent passwd "$USER" | cut -d: -f7` on Linux,
     `dscl . -read ~ UserShell` on macOS.
   - Soften the hint: on centrally managed accounts, `chsh` may not work.
3. **The git LFS filter is `required = true`, but git-lfs is never
   installed,** so cloning an LFS repo fails. Add `git-lfs` to `Brewfile` and
   `Aptfile`, or drop `required`.

## Layer hooks

4. **tmux drop-ins:** add `source-file -q ~/.config/tmux/conf.d/*.conf` before
   the `~/.tmux.local.conf` line, so layers can ship tmux config without taking
   over the machine-local file. Mirrors how zsh loads `~/.config/zsh/*.zsh`.
5. **Emacs drop-ins:** at the end of `init.el`, load `~/.emacs.d/lisp/*.el` (or
   `~/.emacs.d/local.el`) if present, so layers and machines can add load paths
   and settings, e.g. where a distro puts `clang-format.el`.
   - Alternatively, find `clang-format.el` relative to
     `(executable-find "clang-format")` instead of a fixed list of paths.
6. **Document the interfaces layers rely on,** and keep them stable:
   - `_git_prompt` (the prompt's VCS segment)
   - `mosh-dev`
   - the load order of `~/.config/zsh/*.zsh` (alphabetical, after `zshrc`)
   - `~/.config/git/layer.gitconfig`

   Optionally, make `mosh-dev` configurable instead of redefinable, e.g.
   `${DOTFILES_MOSH:-mosh}` and `${DOTFILES_REMOTE_TMUX:-tmux}`.

## Smaller improvements

7. **Aptfile parity with Brewfile:** add `yarnpkg` (yarn) and `node-typescript`
   (typescript). Note that uv, micromamba, and bun aren't in distro repos.
8. `export HOMEBREW_NO_ANALYTICS=1` in `zshrc` or `install`.
9. Optionally, `install --no-macos-defaults`. On managed Macs, some of those
   keys are set by policy.
10. tmux settings worth considering: `renumber-windows on`, `monitor-bell on`
    with `bell-action any`, `set-clipboard on`, `focus-events on`,
    `escape-time 5` (also helps Emacs), and a larger `history-limit`.
