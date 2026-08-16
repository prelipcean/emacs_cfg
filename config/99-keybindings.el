;;; 99-keybindings.el --- Global custom shortcuts and keybindings -*- lexical-binding: t; -*-

;;; Commentary:
;; This file defines custom global keybindings that apply across the entire
;; editor, independent of specific major modes or packages.  It includes
;; shortcuts for rapid file navigation and configuration management.

;;; Code:

;; ==========================================
;; GLOBAL SHORTCUTS & NAVIGATION
;; ==========================================

;; Quickly open recent files using recentf
(global-set-key (kbd "C-c r") 'recentf-open-files)

;; Instantly open your main init.el file from anywhere in Emacs
(global-set-key (kbd "C-c e")
		(lambda ()
		  (interactive)
		  (find-file "~/.emacs.d/init.el")))

;; (You can add more global-set-key commands here as your config grows!)

(provide '99-keybindings)
;;; 99-keybindings.el ends here
