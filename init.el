;; init.el - Main configuration

;; Reset Garbage Collection threshold after startup (related to early-init.el)
(add-hook 'emacs-startup-hook
          (lambda () (setq gc-cons-threshold (* 16 1024 1024))))

;; ==========================================
;; 0. PACKAGE MANAGEMENT & USE-PACKAGE
;; ==========================================

(require 'package)
(setq package-archives
      '(("gnu"    . "https://elpa.gnu.org/packages/")
        ("nongnu" . "https://elpa.nongnu.org/packages/")
        ("melpa"  . "https://melpa.org/packages/")))

;; Bootstrap `use-package` (Built into Emacs 29+)
(require 'use-package)
;; Tell use-package to ALWAYS auto-download packages if they are missing
(setq use-package-always-ensure t)

;; ==========================================
;; 1. CORE SETTINGS
;; ==========================================
;; We can use a special `use-package emacs` block to organize core settings cleanly.

(use-package emacs
  :ensure nil ; Don't try to download Emacs from the internet!
  :config

  ;; Start maximized (Choose THIS or the width/height below)
  (add-to-list 'default-frame-alist '(fullscreen . maximized))

  ;; OR, set a specific character size:
  ;; (add-to-list 'default-frame-alist '(width . 170))
  ;; (add-to-list 'default-frame-alist '(height . 45))

  ;; Clean UI and navigation
  (global-display-line-numbers-mode t)
  (global-hl-line-mode t)
  (save-place-mode t)
  (setq confirm-kill-emacs 'yes-or-no-p)
  (column-number-mode t)
  (show-paren-mode t)
  (electric-pair-mode t)
  (setq ring-bell-function 'ignore)
  (recentf-mode t)
  (setq scroll-conservatively 101)
  (setq scroll-margin 3)

  ;; Backups
  (setq backup-directory-alist '(("." . "~/.emacs.d/backups")))
  (setq auto-save-file-name-transforms '((".*" "~/.emacs.d/auto-save-list/" t)))
  (setq make-backup-files t)
  (setq auto-save-default t)

  ;; Spacing rules
  (setq-default indent-tabs-mode nil)
  (setq-default tab-width 2)
  (setq tab-always-indent nil)

  ;; Window movement
  (windmove-default-keybindings)

  ;; Cleanup
  (add-hook 'before-save-hook 'whitespace-cleanup))

;; ==========================================
;; 2. EMBEDDED C PROGRAMMING SETUP
;; ==========================================

;; cc-mode is built-in, so we tell use-package NOT to download it (:ensure nil)
(use-package cc-mode
  :ensure nil
  :bind (:map c-mode-base-map
              ("C-c o" . ff-find-other-file)) ; Quickly swap .c and .h files
  :hook (c-mode-common . (lambda ()
                           (c-set-style "bsd")
                           (setq c-basic-offset 2)
                           ;; Highlight keywords
                           (font-lock-add-keywords nil
                                                   '(("\\<\\(FIXME\\|TODO\\|BUG\\|HACK\\):"
                                                      1 font-lock-warning-face t))))))

;; Eglot (LSP) - Built into Emacs 29+
(use-package eglot
  :ensure nil
  :hook ((c-mode . eglot-ensure)
         (c++-mode . eglot-ensure)))

;; GDB Visual Debugger - Built-in
(use-package gdb-mi
  :ensure nil
  :config
  (setq gdb-many-windows t)
  (setq gdb-show-main t))

;; Compilation settings - Built-in
(use-package compile
  :ensure nil
  :bind (("<f5>" . compile)
         ("<f6>" . recompile))
  :config
  (setq compilation-scroll-output t))

;; ==========================================
;; 3. THEME AND FONT CONFIGURATION
;; ==========================================

;; Note how use-package automatically downloads this if it's missing!
(use-package catppuccin-theme
  :config
  (setq catppuccin-flavor 'latte)
  (load-theme 'catppuccin t)
  (set-face-attribute 'default nil :family "Menlo" :height 160))

;; ==========================================
;; 4. WHICH-KEY
;; ==========================================

(use-package which-key
  :config
  (which-key-mode)
  (setq which-key-idle-delay 0.5)
  (setq which-key-setup-side-window-bottom t))

;; ==========================================
;; COMPLETION & SEARCH (Ivy, Counsel, Swiper)
;; ==========================================

(use-package ivy
  :config
  (ivy-mode 1)
  (setq ivy-use-virtual-buffers t) ; Include recentf/bookmarks in buffer switch
  (setq ivy-count-format "(%d/%d) "))

(use-package counsel
  :after ivy
  :config
  (counsel-mode 1))

(use-package swiper
  :after ivy
  :bind (("C-s" . swiper))) ; Modern interactive search on C-s


;; ==========================================
;; GIT INTEGRATION (Magit)
;; ==========================================

(use-package magit
  :bind (("C-x g" . magit-status)))


;; ==========================================
;; CODE AUTO-COMPLETION (Company Mode)
;; ==========================================

(use-package company
  :hook (after-init . global-company-mode)
  :config
  (setq company-idle-delay 0.2)             ; Fast popup response
  (setq company-minimum-prefix-length 2)     ; Trigger after 2 characters
  (setq company-tooltip-align-annotations t) ; Align type/signature annotations
  (setq company-require-match nil))


;; ==========================================
;; UI & MODELINE (Doom Modeline & Themes)
;; ==========================================

;; Modern status line at the bottom
(use-package doom-modeline
  :init
  (doom-modeline-mode 1)
  :config
  (setq doom-modeline-height 25)
  (setq doom-modeline-bar-width 3))

;; Optional: Doom One theme (Uncomment if switching away from Catppuccin)
;; (use-package doom-themes
;;   :config
;;   (load-theme 'doom-one t)
;;   (doom-themes-visual-bell-config))

;; ==========================================
;; 5. CUSTOM KEYBINDINGS
;; ==========================================

(global-set-key (kbd "C-c r") 'recentf-open-files)
(global-set-key (kbd "C-c e")
                (lambda ()
                  (interactive)
                  (find-file "~/.emacs.d/init.el")))

;; ==========================================
;; 6. AUTO-GENERATED VARIABLES
;; ==========================================
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(package-selected-packages
   '(catppuccin-theme company counsel doom-modeline ivy magit which-key)))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
