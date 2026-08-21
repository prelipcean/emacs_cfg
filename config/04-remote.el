;;; 04-remote.el --- TRAMP configuration for embedded targets -*- lexical-binding: t; -*-

;;; Commentary:
;;  TBD

;;; Code:
(use-package tramp
  :ensure nil
  :config
  ;; 1. Use inline SSH rather than out-of-band SCP
  (setq tramp-default-method "ssh")

  ;; 2. Enforce a "dumb" terminal to prevent prompt-parsing lockups
  (setq tramp-terminal-type "dumb")

  ;; 3. Prevent flash memory wear and clutter on the embedded target
  (setq tramp-backup-directory-alist backup-directory-alist)
  (setq tramp-auto-save-directory "~/.emacs.d/tramp-autosave/")

  ;; 4. Inherit the embedded target's custom $PATH
  (add-to-list 'tramp-remote-path 'tramp-own-remote-path)

  ;; 5. Optimize SSH connections (Multiplexing)
  (setq tramp-use-ssh-controlmaster-options nil) ; Defer to ~/.ssh/config

  ;; Optional: Disable version control integration for remote files.
  ;; Running Git over TRAMP on a slow board will lock up the UI.
  (setq vc-ignore-dir-regexp
	(format "\\(%s\\)\\|\\(%s\\)"
		vc-ignore-dir-regexp
		tramp-file-name-regexp)))

(provide '04-remote.el)
;;; 04-remote.el ends here
