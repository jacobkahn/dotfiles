;; -*- lexical-binding: t -*-

;; Me
(setq user-full-name "Jacob Kahn")
(setq user-mail-address "jacobkahn1@gmail.com")

;; MELPA (prefer GNU / NonGNU ELPA releases over MELPA snapshots)
(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
(setq package-archive-priorities
      '(("gnu"    . 20)
        ("nongnu" . 10)
        ("melpa"  . 0)))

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
                   (java       java-mode       java-ts-mode)
                   (javascript javascript-mode js-ts-mode)
                   (javascript js-mode         js-ts-mode)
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
                  java-ts-mode
                  js-ts-mode
                  json-ts-mode
                  mhtml-ts-mode
                  python-ts-mode
                  rust-ts-mode
                  toml-ts-mode
                  tsx-ts-mode
                  typescript-ts-mode
                  yaml-ts-mode))
        ;; `interpreter-mode-alist' maps node/nodejs to `js-mode', which isn't
        ;; in `treesit-major-mode-remap-alist'.
        (add-to-list 'major-mode-remap-alist '(js-mode . js-ts-mode))
        (setopt treesit-auto-install-grammar 'ask))
    ;; Emacs 29-30: remap modes when grammars are present (e.g. from apt or
    ;; ~/.emacs.d/tree-sitter/), and define source URLs for manual installs via
    ;; `M-x treesit-install-language-grammar'. Pin ABI-14 tags on older
    ;; libtree-sitter (e.g. Ubuntu 24.04 / Emacs 29.3).
    (let ((abi14 (and (fboundp 'treesit-library-abi-version)
                      (<= (treesit-library-abi-version) 14))))
      (setq treesit-language-source-alist
            `((css        "https://github.com/tree-sitter/tree-sitter-css"         ,@(when abi14 '("v0.23.1")))
              (dockerfile "https://github.com/camdencheek/tree-sitter-dockerfile"  ,@(when abi14 '("v0.2.0")))
              (go         "https://github.com/tree-sitter/tree-sitter-go"          ,@(when abi14 '("v0.23.4")))
              (gomod      "https://github.com/camdencheek/tree-sitter-go-mod"      ,@(when abi14 '("v1.1.0")))
              (java       "https://github.com/tree-sitter/tree-sitter-java"        ,@(when abi14 '("v0.23.5")))
              (javascript "https://github.com/tree-sitter/tree-sitter-javascript"  ,@(when abi14 '("v0.23.1")))
              (jsdoc      "https://github.com/tree-sitter/tree-sitter-jsdoc"       ,@(when abi14 '("v0.23.2")))
              (json       "https://github.com/tree-sitter/tree-sitter-json"        ,@(when abi14 '("v0.24.8")))
              (python     "https://github.com/tree-sitter/tree-sitter-python"      ,@(when abi14 '("v0.23.6")))
              (rust       "https://github.com/tree-sitter/tree-sitter-rust"        ,@(when abi14 '("v0.23.3")))
              (toml       "https://github.com/tree-sitter-grammars/tree-sitter-toml" ,@(when abi14 '("v0.6.0")))
              (tsx        "https://github.com/tree-sitter/tree-sitter-typescript"  ,(when abi14 "v0.23.2") "tsx/src")
              (typescript "https://github.com/tree-sitter/tree-sitter-typescript"  ,(when abi14 "v0.23.2") "typescript/src")
              (yaml       "https://github.com/tree-sitter-grammars/tree-sitter-yaml" ,@(when abi14 '("v0.6.1"))))))
    ;; Run after init.d/*.el so layers can append to `treesit-extra-load-path'.
    (add-hook 'after-init-hook #'my/enable-available-treesit-modes)))

;; Modes not covered by built-ins (NonGNU ELPA / MELPA, or distro elpa-* packages).
;; Layers (init.d/*.el) can set `my/install-elpa-packages' to nil to skip network
;; installs (e.g. when using distro packages or under corp software guidelines).
(defvar my/install-elpa-packages t
  "When non-nil, install missing packages in `my/elpa-packages' from ELPA/MELPA.")

(defvar my/elpa-packages
  '((markdown-mode  "markdown-mode")
    (git-modes      "git-modes" "gitignore-mode")
    (protobuf-mode  "protobuf-mode")
    (bazel          "bazel" "bazel-mode")
    (terraform-mode "terraform-mode"))
  "Alist of (PACKAGE . LIBRARIES) to ensure if none of LIBRARIES are on `load-path'.")

(defun my/setup-extra-modes ()
  "Install missing `my/elpa-packages' (if enabled) and wire extra mode associations."
  (when my/install-elpa-packages
    (let (missing)
      (dolist (entry my/elpa-packages)
        (let ((pkg (car entry))
              (libs (cdr entry)))
          (unless (or (package-installed-p pkg)
                      (let ((found nil))
                        (dolist (lib libs found)
                          (when (locate-library lib)
                            (setq found t)))))
            (push pkg missing))))
      (setq missing (nreverse missing))
      (when missing
        (unless package-archive-contents
          (condition-case err
              (package-refresh-contents)
            (error
             (message "Skipping package install (archive refresh failed: %s)"
                      (error-message-string err)))))
        (when package-archive-contents
          (dolist (pkg missing)
            (when (assoc pkg package-archive-contents)
              (condition-case err
                  (package-install pkg)
                (error
                 (message "Failed to install %s: %s"
                          pkg (error-message-string err))))))))))
  (when (locate-library "markdown-mode")
    (autoload 'markdown-mode "markdown-mode" nil t)
    (autoload 'gfm-mode "markdown-mode" nil t)
    (add-to-list 'auto-mode-alist '("\\.markdown\\'" . markdown-mode))
    (add-to-list 'auto-mode-alist '("\\.md\\'" . markdown-mode))
    (add-to-list 'auto-mode-alist '("README\\.md\\'" . gfm-mode))))

;; Run after init.d/*.el so layers can override `my/install-elpa-packages'.
(add-hook 'after-init-hook #'my/setup-extra-modes)

;; In tmux, copy kills to the system clipboard (OSC 52, which tmux forwards)
(setq xterm-tmux-extra-capabilities '(modifyOtherKeys setSelection))

;; Drop-ins from layers or this machine
(dolist (file (file-expand-wildcards (locate-user-emacs-file "init.d/*.el")))
  (load file nil t))

(provide 'init)

