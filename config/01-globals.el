;;; 01-globals.el --- Core user interface and editor preferences -*- lexical-binding: t; -*-

;;; Commentary:
;; This file defines core Emacs settings, user interface cleanups, navigation
;; helpers, backup management, and global behaviors that apply across the entire editor.

;;; Code:

;; ==========================================
;; CORE EMACS PREFERENCES
;; ==========================================
(use-package emacs
  :ensure nil ; Built into Emacs; do not attempt to download
  :config
  ;; Start Emacs fully maximized on launch
  (add-to-list 'default-frame-alist '(fullscreen . maximized))

  ;; ------------------------------------------
  ;; UI & DISPLAY CLEANUPS
  ;; ------------------------------------------
  (global-display-line-numbers-mode t) ; Show line numbers globally
  (global-hl-line-mode t)              ; Highlight the current line for better visibility
  (save-place-mode t)                  ; Remember cursor position in files when reopening them
  (setq confirm-kill-emacs 'yes-or-no-p) ; Require full confirmation before closing Emacs
  (column-number-mode t)               ; Show column number alongside line number in modeline
  (show-paren-mode t)                  ; Highlight matching parentheses and braces instantly
  (electric-pair-mode t)               ; Automatically insert closing quotes and parens
  (setq ring-bell-function 'ignore)    ; Disable the annoying audio/visual bell

  ;; ------------------------------------------
  ;; NAVIGATION & SAVING UTILITIES
  ;; ------------------------------------------
  (recentf-mode t)                     ; Keep track of recently opened files
  (windmove-default-keybindings)       ; Shift + Arrow keys to switch between window splits easily
  (add-hook 'before-save-hook 'whitespace-cleanup) ; Automatically clean trailing whitespace on save

  ;; ------------------------------------------
  ;; BACKUP & AUTO-SAVE MANAGEMENT
  ;; ------------------------------------------
  (setq backup-directory-alist '(("." . "~/.emacs.d/backups")))       ; Store backup files in a dedicated folder
  (setq auto-save-file-name-transforms '((".*" "~/.emacs.d/auto-save-list/" t))) ; Centralize auto-saves
  (setq make-backup-files t)           ; Enable file backups (~ files)
  (setq auto-save-default t))          ; Enable automatic background saving
  
  ;; ==========================================
  ;; WARNING SUPPRESSION
  ;; ==========================================
  ;; Prevent non-critical warnings from splitting the window and stealing focus
  (setq warning-minimum-level :error)
  
  ;; Hide the asynchronous native compilation warnings completely 
  (setq native-comp-async-report-warnings-errors nil)

(provide '01-globals)
;;; 01-globals.el ends here
