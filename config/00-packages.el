;;; 00-packages.el --- Package manager and archive initialization -*- lexical-binding: t; -*-

;;; Commentary:
;; This file initializes Emacs's built-in package management system, configures
;; the primary package repositories (MELPA, GNU, NonGNU), and bootstraps
;; 'use-package' so that all subsequent configuration files can manage
;; dependencies seamlessly.

;;; Code:

;; ==========================================
;; PACKAGE ARCHIVES SETUP
;; ==========================================
(require 'package)
(setq package-archives
      '(("gnu"    . "https://elpa.gnu.org/packages/")
	("nongnu" . "https://elpa.nongnu.org/packages/")
	("melpa"  . "https://melpa.org/packages/")))

;; Initialize package structures if not already initialized
(unless (bound-and-true-p package--initialized)
  (package-initialize))
  
;; ==========================================
;; AUTO-REFRESH PACKAGE CACHE
;; ==========================================
;; If the package cache is empty, fetch the latest index before trying to install anything.
(unless package-archive-contents
  (package-refresh-contents))

;; ==========================================
;; USE-PACKAGE BOOTSTRAP
;; ==========================================
(require 'use-package)
(setq use-package-always-ensure t) ; Automatically download and install missing packages by default

(provide '00-packages)
;;; 00-packages.el ends here
