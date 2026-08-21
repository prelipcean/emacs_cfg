;;; 02-editor.el --- Themes, navigation, project management, and search tools -*- lexical-binding: t; -*-

;;; Commentary:
;; This file configures visual elements (themes, fonts, which-key, rainbow-delimiters),
;; search utilities (Ivy, Swiper, Counsel), project management (Projectile, Counsel-Projectile),
;; version control (Magit), and file hygiene (EditorConfig).

;;; Code:

;; ==========================================
;; THEME & TYPOGRAPHY
;; ==========================================
;; Option A: Catppuccin Theme
(use-package catppuccin-theme
  :config
  (setq catppuccin-flavor 'latte)      ; Set theme flavor
  (load-theme 'catppuccin t)           ; Load Catppuccin theme on start
  (set-face-attribute 'default nil :family "JetBrainsMono NF" :height 160)) ; Set font family and size (16pt)

;; Option B: Doom Themes & Doom One
;; (use-package doom-themes
;;   :config
;;   (setq doom-themes-enable-bold t    ; if nil, bold is universally disabled
;;         doom-themes-enable-italic t) ; if nil, italics is universally disabled
;;   (load-theme 'doom-one t)
;;   ;; Enable flashing mode-line on errors
;;   (doom-themes-visual-bell-config))

;; ==========================================
;; MODELINE (Doom Modeline)
;; ==========================================
(use-package doom-modeline
  :init
  (doom-modeline-mode 1)
  :config
  (setq doom-modeline-height 25)
  (setq doom-modeline-bar-width 3)
  ;; Ensure the modeline explicitly uses the new icon backend
  (setq doom-modeline-icon t))

;; ==========================================
;; KEYBINDING DISCOVERY (Which-Key)
;; ==========================================
(use-package which-key
  :config
  (which-key-mode 1)
  (setq which-key-idle-delay 0.5)
  (setq which-key-setup-side-window-bottom t))

;; ==========================================
;; MINIBUFFER COMPLETION & SEARCH (Ivy, Swiper, Counsel)
;; ==========================================
(use-package ivy
  :config
  (ivy-mode 1)
  (setq ivy-use-virtual-buffers t)     ; Include bookmarks and recent files in buffer switching
  (setq ivy-count-format "(%d/%d) "))

(use-package swiper
  :after ivy
  :bind (("C-s" . swiper)))            ; Replace standard incremental search with Swiper

(use-package counsel
  :after ivy
  :config
  (counsel-mode 1))

;; ==========================================
;; GIT INTEGRATION (Magit)
;; ==========================================
(use-package magit
  :bind (("C-x g" . magit-status)))    ; Open Magit status dashboard with C-x g

;; ==========================================
;; PROJECT MANAGEMENT (Projectile)
;; ==========================================
(use-package projectile
  :config
  (projectile-mode 1)
  (setq projectile-completion-system 'ivy) ; Integrate Projectile with Ivy
  :bind-keymap
  ("C-c p" . projectile-command-map))      ; Bind project commands under C-c p prefix

;; ==========================================
;; ADVANCED PROJECT SEARCH (Counsel-Projectile)
;; ==========================================
(use-package counsel-projectile
  :after (projectile counsel)
  :config
  (counsel-projectile-mode 1))         ; Replace standard projectile actions with rich Ivy menus

;; ==========================================
;; EDITOR CONFIGURATION & BRACE COLORING
;; ==========================================
(use-package editorconfig
  :config
  (editorconfig-mode 1))               ; Respect project-level .editorconfig rules

(use-package rainbow-delimiters
  :hook (prog-mode . rainbow-delimiters-mode)) ; Color-code matching parens/braces by depth

(provide '02-editor)
;;; 02-editor.el ends here
