;;; init.el --- Main bootstrapper for modular Emacs configuration -*- lexical-binding: t; -*-

;;; Commentary:
;; This file serves as the core entry point for Emacs.  It resets the garbage
;; collection threshold after startup, sequentially loads pre-configuration overrides,
;; modules from the config/ directory, post-configuration personal overrides,
;; and houses auto-generated variables at the very bottom.

;;; Code:

;; ==========================================
;; 1. STARTUP PERFORMANCE MANAGEMENT
;; ==========================================
(add-hook 'emacs-startup-hook
	  (lambda ()
	  ;; Reset garbage collection threshold to a sensible size (100MB) after startup completes
	  (setq gc-cons-threshold (* 100 1024 1024))
	  ;; Increase IPC read size for fast JSON parsing from clangd
	  (setq read-process-max (* 1024 1024))))

;; ==========================================
;; 2. MODULAR CONFIGURATION LOADING
;; ==========================================

;; Load personal overrides that must run BEFORE the main config
(mapc 'load (file-expand-wildcards
	     (expand-file-name "personal/pre-*.el" user-emacs-directory)))

;; Load Main Configuration Files in alphabetical/numerical order (00, 01, 02, etc.)
(mapc 'load (file-expand-wildcards
	     (expand-file-name "config/*.el" user-emacs-directory)))

;; Load personal overrides that run AFTER the main config
(mapc 'load (file-expand-wildcards
	     (expand-file-name "personal/*.el" user-emacs-directory)))

;; ==========================================
;; 3. AUTO-GENERATED VARIABLES
;; ==========================================
;; Keep these at the very bottom! Emacs automatically populates these blocks.
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(package-selected-packages nil)
 '(warning-suppress-log-types '((native-compiler))))

(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )

(provide 'init)
;;; init.el ends here
