;; -*- lexical-binding: t; -*-

;; custom file out of init.el
(setq custom-file "~/.emacs.d/custom.el")
;; get trash file
(setq backup-directory-alist '((".*" . "~/.local/share/Trash/files")))

;; add elpaca hook for extensions
(add-hook 'elpaca-after-init-hook (lambda () (load custom-file 'noerror)))

;; adding paths
(dolist (dir '("~/.opencode/bin" "~/opt/bin" "~/.cargo/bin"
               "~/go/bin" "~/thirdparty/bin" "~/.local/bin"))
  (let ((dir (expand-file-name dir)))
    (add-to-list 'exec-path dir)
    (setenv "PATH" (concat dir path-separator (getenv "PATH")))))

;; fixing escape sequences
(require 'ansi-color)
(add-hook 'compilation-filter-hook #'ansi-color-compilation-filter)

;; Sane defaults
(setq inhibit-splash-screen t)
(setq custom-safe-themes t)
(setq-default tab-width 4
              indent-tabs-mode nil)
(setq-default c-basic-offset 4
              c-default-style '((java-mode . "java")
                                (awk-mode . "awk")
                                (other . "bsd")))
(setq-default standard-indent 2)
(setq-default indent-tabs-mode nil)
(setq display-line-numbers-type 'relative)
(setq confirm-kill-processes nil)
(setq use-short-answers t)
(setq org-edit-src-content-indentation 0)

(add-hook 'before-save-hook 'delete-trailing-whitespace)
(tool-bar-mode 0)
(menu-bar-mode 0)
(scroll-bar-mode 0)
(column-number-mode 1)
(show-paren-mode 1)
(global-display-line-numbers-mode 1)
(global-set-key [escape] 'keyboard-escape-quit)
(delete-selection-mode 1)
(electric-indent-mode 1)
(electric-pair-mode 1)

(ido-mode 1)
(ido-everywhere 1)

(windmove-mode 1)
(which-key-mode 1)
(windmove-default-keybindings)

;; Dired
(require 'dired-x)
(setq dired-omit-files
      (concat dired-omit-files "\\|^\\..+$"))
(setq-default dired-dwim-target t)
(setq dired-listing-switches "-alh")
(setq dired-mouse-drag-files t)

;; Whitespace
(setq whitespace-style '(face trailing tabs spaces space-mark tab-mark))
(defun my/whitespace-setup ()
  "Show whitespace and strip trailing blanks on save, in this buffer only."
  (whitespace-mode +1)
  (add-hook 'before-save-hook #'delete-trailing-whitespace nil t))

(add-hook 'prog-mode-hook #'my/whitespace-setup)

;; Auto-save
(auto-save-visited-mode)
(setq auto-save-default nil)

;; Binds
(global-set-key (kbd "C-c b l") '(lambda () (interactive) (switch-to-buffer nil)))
(global-set-key (kbd "C-c b s") #'split-window-right)
(global-set-key (kbd "C-c C-w") #'whitespace-mode)
(global-set-key (kbd "C-c c") 'compile)
(global-set-key (kbd "C-c g") 'magit)
(global-set-key (kbd "C-M-n") 'move-text-down)
(global-set-key (kbd "C-M-p") 'move-text-up)

(global-unset-key (kbd "M-<down-mouse-1>"))
(global-set-key (kbd "M-<mouse-1>") 'mc/add-cursor-on-click)
(global-set-key (kbd "C-c C-a") 'mc/edit-lines)
(global-set-key (kbd "C->") 'mc/mark-next-like-this)
(global-set-key (kbd "C-<") 'mc/mark-previous-like-this)
(global-set-key (kbd "C-c m n") 'mc/mark-next-like-this)
(global-set-key (kbd "C-c m p") 'mc/mark-previous-like-this)
(global-set-key (kbd "C-c C-r") 'mc/mark-all-like-this)

(global-set-key (kbd "C-c C-c") 'compile)

(global-set-key (kbd "C-c s e") 'sudo-edit)
(global-set-key (kbd "C-c s f") 'sudo-edit-find-file)

(defun astyle-buffer (&optional justify)
  (interactive)
  (let ((saved-line-number (line-number-at-pos)))
    (shell-command-on-region
     (point-min) (point-max)
     "astyle --style=kr"       ; K&R style
     nil t)
    (goto-line saved-line-number)))

(add-hook 'c-mode-hook
          (lambda ()
            (local-set-key (kbd "M-q") #'astyle-buffer)))

;; Install use-package support
(elpaca elpaca-use-package
  ;; Enable use-package :ensure support for Elpaca.
  (elpaca-use-package-mode))

;; Aesthetics
(add-to-list 'default-frame-alist '(font . "Iosevka Nerd Font-14"))
(set-face-attribute 'default nil :font "Iosevka Nerd Font" :height 140)
(set-face-attribute 'font-lock-comment-face nil
                    :slant 'italic)
(set-face-attribute 'font-lock-keyword-face nil
                    :slant 'italic)


(use-package gruber-darker-theme
  :ensure t)

(use-package rainbow-delimiters
  :ensure t
  :hook ((emacs-lisp-mode . rainbow-delimiters-mode)
         (clojure-mode . rainbow-delimiters-mode)))


;; ;; PACKAGES ;; ;;
;; vterm
(use-package vterm
  :ensure t
  :config
  ;; This hook tells Emacs to follow the shell's current directory
  (add-hook 'vterm-set-window-title-functions
            (lambda (title)
              (when (string-match-p "^vterm:" title)
                ;; vterm passes directory info via title escape sequences
                )))

  ;; Alternatively, vterm has a built-in tracking mechanism:
  (setq vterm-kill-buffer-on-exit t)
  (add-hook 'vterm-mode-hook
            (lambda ()
              (setq-local vterm-directory-tracking t)
              (display-line-numbers-mode -1)))
  )

(defun my/vterm-on-startup ()
    "Open *vterm*, starting the shell in the directory Emacs was launched from."
    (when (and (not noninteractive)
               (not (daemonp)))
      (let ((default-directory
             (or (and (boundp 'command-line-default-directory)
                      command-line-default-directory)
                 (expand-file-name "~"))))
        (vterm))))
  (add-hook 'elpaca-after-init-hook #'my/vterm-on-startup)

;; Git
(use-package magit
  :ensure t)
(use-package transient
  :ensure t)

;; Move Text
(use-package move-text
  :ensure t)

;; ido
(use-package ido-completing-read+
  :ensure t
  :custom
  (ido-ubiquitous-mode 1))
(use-package ido-yes-or-no
  :ensure t
  :custom
  (ido-yes-or-no-mode 1))
;; smex
(use-package smex
  :ensure t
  :config
    (global-set-key (kbd "M-x") 'smex)
  (global-set-key (kbd "M-X") 'smex-major-mode-commands)
  ;; This is your old M-x.
  (global-set-key (kbd "C-c M-x") 'execute-extended-command))

;; cursors
(use-package multiple-cursors
  :ensure t)

(defun my/put-cursor-here ()
  (interactive)
  (mc/create-fake-cursor-at-point))

(defun my/edit-cursors ()
  (interactive)
  (let ((seen (list (point))))
    (dolist (o (mc/all-fake-cursors))
      (if (memq (overlay-start o) seen)
          (mc/remove-fake-cursor o)   ; drop duplicate at the real cursor
        (push (overlay-start o) seen))))
  (mc/maybe-multiple-cursors-mode))

;; completions
(use-package company
  :ensure t
  :custom
  (global-company-mode t)
  (company-idle-delay .25)
  (company-minimum-prefix-length 2)
  (company-show-numbers t)
  (company-tooltip-align-annotations 't))

;; sudo manipulation
(use-package sudo-edit
  :ensure t)

;; tide (typescript)
(use-package tide
  :ensure t)

(defun rc/turn-on-tide-and-flycheck ()  ;Flycheck is a dependency of tide
  (interactive)
  (tide-setup)
  (flycheck-mode 1))

(add-hook 'typescript-mode-hook 'rc/turn-on-tide-and-flycheck)
(add-hook 'before-save-hook 'tide-format-before-save)

;; NO CONFIG ;;
(use-package zig-mode :ensure t)
(use-package rust-mode :ensure t)
(use-package yaml-mode :ensure t)
(use-package toml-mode :ensure t)
(use-package dockerfile-mode :ensure t)
(use-package lua-mode :ensure t)
(use-package go-mode :ensure t)
(use-package nix-mode :ensure t)
(use-package typescript-mode :ensure t)
(use-package cmake-mode :ensure nil)
(use-package odin-mode
  :ensure (:host github :repo "mattt-b/odin-mode")
  :mode ("\\.odin\\'" . odin-mode))

;; FOR DIRTY LSPS (ICK) ;;
(use-package eglot
  :hook
  (nix-mode . eglot-ensure)
  (lua-mode . eglot-ensure)
  :config
  (add-to-list 'eglot-server-programs
               '(nix-mode . ("nixd"))))

(with-eval-after-load 'nix-mode
  (define-key nix-mode-map (kbd "M-q") #'nix-mode-format))
