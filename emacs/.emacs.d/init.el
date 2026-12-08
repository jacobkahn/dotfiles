;; -*- lexical-binding: t -*-

;; Me
(setq user-full-name "Jacob Kahn")
(setq user-mail-address "jacobkahn1@gmail.com")

;; MELPA
(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)

;; Keep Customize (including package-selected-packages) out of stowed init.el.
(setq custom-file (locate-user-emacs-file "custom.el"))
(load custom-file 'noerror)

;; Row and column numbers
(line-number-mode t)
(column-number-mode t)

;; Turn off menu bars
(menu-bar-mode -1)
(when (fboundp 'scroll-bar-mode)
  (scroll-bar-mode -1))
(when (fboundp `tool-bar-mode)
  (tool-bar-mode -1))

;; Echo keystrokes
(setq echo-keystrokes 0.1)

;; Show matching things
(setq show-paren-delay 0)
(show-paren-mode t)

;; Autosave files to the temp directory
(setq backup-directory-alist `((".*" . ,temporary-file-directory)))
(setq auto-save-file-name-transforms `((".*" ,temporary-file-directory t)))

;; Enable the mouse.
(xterm-mouse-mode t)

;; Disable all version control.
(setq vc-handled-backends nil)

;; Always syntax highlight.
(global-font-lock-mode 1)

;; Default to 2 space indent and replace tabs with spaces.
(setq-default indent-tabs-mode nil)
(setq-default tab-width 2)
(setq-default fill-column 80)

;; Use C-w for killing words like bash does, and move kill-region to C-q.
(global-set-key (kbd "C-w") 'backward-kill-word)
(global-set-key (kbd "C-q") 'kill-region)

;; Treat .h files as C++ files.
(add-to-list 'auto-mode-alist '("\\.h\\'" . c++-mode))

;; C++-specific settings
(setq-default c-basic-offset 2)

;; Don't indent on opening a C++ namespace, an extern block, or on case labels.
(require 'cc-mode)
(c-set-offset 'inextern-lang 0)
(c-set-offset 'innamespace 0)
(c-set-offset 'case-label 0)
(c-set-offset 'arglist-intro '+)
(c-set-offset 'arglist-close 0)

;; Subword mode. Enable by default, globally
;; move cursor by camelCase
(global-subword-mode 1) ;; 1 for on, 0 for off
;; make toggleable in individual buffers
(global-set-key (kbd "C-c C-w") 'subword-mode)

;; clang-format.el and cmake-mode.el, from Homebrew or distro packages
(dolist (dir (append '("/opt/homebrew/share/clang"
                       "/usr/local/share/clang"
                       "/opt/homebrew/share/emacs/site-lisp/cmake"
                       "/usr/share/emacs/site-lisp/cmake-data")
                     (file-expand-wildcards "/usr/share/emacs/site-lisp/clang-format*")))
  (when (file-directory-p dir)
    (add-to-list 'load-path dir)))

;; Clang format
(when (require 'clang-format nil t)
  (defun set-clang-format-shortcuts ()
    "Set keyboard shortcuts for running clang-format."
    (local-set-key (kbd "C-c r") 'clang-format-region)
    (local-set-key (kbd "C-c b") 'clang-format-buffer))
  (add-hook 'c++-mode-hook 'set-clang-format-shortcuts))

;; CMake
(require 'cmake-mode nil t)

;; Extra filename associations for built-in modes
(add-to-list 'auto-mode-alist '("/Brewfile\\'" . ruby-mode))
(add-to-list 'auto-mode-alist '("/zshrc\\'" . sh-mode))
(add-to-list 'auto-mode-alist '("\\.[cm]js\\'" . javascript-mode))
(add-to-list 'auto-mode-alist '("\\.plist\\'" . nxml-mode))

;; Tree-sitter highlighting (built-in modes; grammars come from apt or Emacs)
(defun my/enable-available-treesit-modes ()
  "Enable built-in tree-sitter modes whose grammars are installed (Emacs 29-30)."
  (interactive)
  (dolist (entry '((css        css-mode        css-ts-mode)
                   (javascript javascript-mode js-ts-mode)
                   (json       js-json-mode    json-ts-mode)
                   (python     python-mode     python-ts-mode)
                   (toml       conf-toml-mode  toml-ts-mode)))
    (when (treesit-language-available-p (nth 0 entry))
      (add-to-list 'major-mode-remap-alist (cons (nth 1 entry) (nth 2 entry)))))
  (dolist (entry '((dockerfile "\\(?:Dockerfile\\(?:\\..*\\)?\\|\\.[Dd]ockerfile\\)\\'" dockerfile-ts-mode)
                   (go         "\\.go\\'"           go-ts-mode)
                   (gomod      "/go\\.mod\\'"       go-mod-ts-mode)
                   (rust       "\\.rs\\'"           rust-ts-mode)
                   (tsx        "\\.tsx\\'"          tsx-ts-mode)
                   (typescript "\\.[cm]?ts\\'"      typescript-ts-mode)
                   (yaml       "\\.ya?ml\\'"        yaml-ts-mode)))
    (when (treesit-language-available-p (nth 0 entry))
      (add-to-list 'auto-mode-alist (cons (nth 1 entry) (nth 2 entry))))))

(when (and (fboundp 'treesit-available-p) (treesit-available-p))
  (require 'treesit)
  (setq treesit-font-lock-level 4)
  (if (boundp 'treesit-enabled-modes)
      ;; Emacs 31+: canonical built-in remapping and on-demand grammar install.
      ;; Keeps C/C++ on cc-mode (above), CMake on site-lisp, and shell on sh-mode (zsh).
      (progn
        (setopt treesit-enabled-modes
                '(css-ts-mode
                  dockerfile-ts-mode
                  go-mod-ts-mode
                  go-ts-mode
                  go-work-ts-mode
                  js-ts-mode
                  json-ts-mode
                  mhtml-ts-mode
                  python-ts-mode
                  rust-ts-mode
                  toml-ts-mode
                  tsx-ts-mode
                  typescript-ts-mode
                  yaml-ts-mode))
        (setopt treesit-auto-install-grammar 'ask))
    ;; Emacs 29-30: remap modes when grammars are present (e.g. from apt or
    ;; ~/.emacs.d/tree-sitter/), and define source URLs for manual installs via
    ;; `M-x treesit-install-language-grammar'.
    (setq treesit-language-source-alist
          '((css "https://github.com/tree-sitter/tree-sitter-css")
            (dockerfile "https://github.com/camdencheek/tree-sitter-dockerfile")
            (go "https://github.com/tree-sitter/tree-sitter-go")
            (gomod "https://github.com/camdencheek/tree-sitter-go-mod")
            (javascript "https://github.com/tree-sitter/tree-sitter-javascript")
            (jsdoc "https://github.com/tree-sitter/tree-sitter-jsdoc")
            (json "https://github.com/tree-sitter/tree-sitter-json")
            (python "https://github.com/tree-sitter/tree-sitter-python")
            (rust "https://github.com/tree-sitter/tree-sitter-rust")
            (toml "https://github.com/tree-sitter-grammars/tree-sitter-toml")
            (tsx "https://github.com/tree-sitter/tree-sitter-typescript" nil "tsx/src")
            (typescript "https://github.com/tree-sitter/tree-sitter-typescript" nil "typescript/src")
            (yaml "https://github.com/tree-sitter-grammars/tree-sitter-yaml")))
    ;; Run after init.d/*.el so layers can append to `treesit-extra-load-path'.
    (add-hook 'after-init-hook #'my/enable-available-treesit-modes)))

;; Modes not covered by built-ins (installed via NonGNU ELPA / MELPA)
(when (require 'use-package nil t)
  (use-package markdown-mode
    :ensure t
    :mode (("\\.markdown\\'" . markdown-mode)
           ("\\.md\\'"       . markdown-mode)
           ("README\\.md\\'" . gfm-mode)))
  (use-package git-modes
    :ensure t
    :defer t)
  (use-package protobuf-mode
    :ensure t
    :defer t)
  (use-package bazel
    :ensure t
    :defer t)
  (use-package terraform-mode
    :ensure t
    :defer t))

;; In tmux, copy kills to the system clipboard (OSC 52, which tmux forwards)
(setq xterm-tmux-extra-capabilities '(modifyOtherKeys setSelection))

;; Drop-ins from layers or this machine
(dolist (file (file-expand-wildcards (locate-user-emacs-file "init.d/*.el")))
  (load file nil t))

(provide 'init)

