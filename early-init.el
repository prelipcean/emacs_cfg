;; early-init.el - Runs before package and UI initialization

;; Disable GUI elements early to prevent UI flashing
(push '(menu-bar-lines . 0) default-frame-alist)
(push '(tool-bar-lines . 0) default-frame-alist)
(push '(vertical-scroll-bars . nil) default-frame-alist)

;; Disable the startup splash screen immediately
(setq inhibit-startup-screen t
      inhibit-startup-message t)

;; Defer garbage collection during startup to drastically speed up boot time
(setq gc-cons-threshold most-positive-fixnum)
