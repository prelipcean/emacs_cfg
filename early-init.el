;;; early-init.el --- Early initialization and pre-startup performance tweaks -*- lexical-binding: t; -*-

;;; Commentary:
;; This file executes before the graphical user interface and package systems
;; are initialized.  It is used to strip away unnecessary UI chrome (menus, toolbars,
;; scrollbars) to prevent flashing during boot, suppress startup screens, and
;; temporarily maximize the garbage collection threshold for lightning-fast startup speeds.

;;; Code:

;; ==========================================
;; UI CHROME SUPPRESSION
;; ==========================================
;; Disable GUI elements early in frame creation to prevent visual flashing on launch
(push '(menu-bar-lines . 0) default-frame-alist)
(push '(tool-bar-lines . 0) default-frame-alist)
(push '(vertical-scroll-bars . nil) default-frame-alist)

;; ==========================================
;; STARTUP SCREEN SUPPRESSION
;; ==========================================
;; Disable the default startup splash screen and welcome message entirely
(setq inhibit-startup-screen t
      inhibit-startup-message t)

;; ==========================================
;; PERFORMANCE TUNING
;; ==========================================
;; Defer garbage collection during startup to drastically speed up boot time
(setq gc-cons-threshold most-positive-fixnum)

(provide 'early-init)
;;; early-init.el ends here
