;; -*- lexical-binding: t -*-

;; Me
(setq user-full-name "Jacob Kahn")
(setq user-mail-address "jacobkahn1@gmail.com")

;; MELPA
(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)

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

;; In tmux, copy kills to the system clipboard (OSC 52, which tmux forwards)
(setq xterm-tmux-extra-capabilities '(modifyOtherKeys setSelection))

;; Drop-ins from layers or this machine
(dolist (file (file-expand-wildcards (locate-user-emacs-file "init.d/*.el")))
  (load file nil t))

(provide 'init)

