;;; 03-development.el --- LSP, C/C++ Environment, and Programming Tools -*- lexical-binding: t; -*-

;;; Commentary:
;; This file configures the core development environment for C and C++
;; development, including lsp-mode, clangd, company-mode, flycheck, and
;; compilation tools.

;;; Code:

;; ==========================================
;; BASE C & C++ PROGRAMMING SETTINGS
;; ==========================================
(use-package cc-mode
  :ensure nil ; Built into Emacs; do not attempt to download from ELPA/MELPA
  ;; Bind C-c o to quickly jump between header (.h) and implementation (.c/.cpp) files
  :bind (:map c-mode-base-map ("C-c o" . ff-find-other-file))
  :hook (c-mode-common . (lambda ()
			   ;; Use the 'bsd' indentation style (consistent 2-space offset)
			   (c-set-style "bsd")
			   (setq c-basic-offset 2)
			   ;; Force spaces instead of hard tabs for predictable alignment
			   (setq-default indent-tabs-mode nil)
			   (setq tab-always-indent nil)
			   ;; Highlight keyword markers in bright warning colors across comments/code
			   (font-lock-add-keywords nil
						   '(("\\<\\(FIXME\\|TODO\\|BUG\\|HACK\\):"
						      1 font-lock-warning-face t))))))

;; ==========================================
;; AUTO-COMPLETION (Company Mode)
;; ==========================================
(use-package company
  :hook (after-init . global-company-mode)
  :config
  (setq company-idle-delay 0.1)              ; Show completion popups almost instantly
  (setq company-minimum-prefix-length 1)     ; Trigger suggestions after typing just 1 character
  (setq company-tooltip-align-annotations t)) ; Cleanly align function return types and signatures

;; ==========================================
;; LANGUAGE SERVER PROTOCOL (LSP Mode)
;; ==========================================
(use-package lsp-mode
  :hook ((c-mode . lsp)
	 (c++-mode . lsp))
  :commands lsp
  :config
  (setq lsp-idle-delay 0.5)                  ; How quickly LSP reacts to code changes
  (setq lsp-enable-symbol-highlighting t)    ; Highlight all occurrences of the symbol under cursor
  (setq lsp-headerline-breadcrumb-enable t)  ; Show file path & enclosing function breadcrumbs at the top

  ;; CRITICAL FOR AOSP/LINUX: Prevent inotify limits from crashing Emacs
  (setq lsp-enable-file-watchers nil)

  ;; Configure clangd specifically for embedded systems
  (setq lsp-clients-clangd-args
	'("--header-insertion=never"         ; Prevent clangd from blindly auto-inserting include paths
	  "--background-index"               ; Build symbol index in the background for instant navigation
	  "-j=4"                             ; Utilize 4 CPU cores for background parsing performance
	  "--malloc-trim")))                 ; Prevent clangd from using excessive memory on AOSP

;; ==========================================
;; LSP USER INTERFACE (LSP-UI)
;; ==========================================
(use-package lsp-ui
  :commands lsp-ui-mode
  :config
  (setq lsp-ui-doc-enable t)                 ; Enable rich documentation popups
  (setq lsp-ui-doc-position 'at-point)       ; Position documentation right next to your cursor
  (setq lsp-ui-sideline-enable t)            ; Enable sideline information panel
  (setq lsp-ui-sideline-show-hover nil)      ; Keep hover clean
  (setq lsp-ui-sideline-show-diagnostics t)) ; Display compiler errors and warnings directly on the right margin

;; ==========================================
;; DEBUGGING & COMPILATION
;; ==========================================
(use-package gdb-mi
  :ensure nil
  :config
  (setq gdb-many-windows t)                  ; Open GDB in a multi-pane layout (source, local variables, stack, breakpoints)
  (setq gdb-show-main t))                    ; Automatically open the main function file when debugging starts

(use-package compile
  :ensure nil
  :bind (("<f5>" . compile)                  ; Press F5 to build your project (defaults to 'make -k')
	 ("<f6>" . recompile))               ; Press F6 to quickly recompile without re-entering commands
  :config
  (setq compilation-scroll-output t))        ; Automatically scroll the build output window so you always see latest errors

;; ==========================================
;; SYNTAX CHECKING (Flycheck)
;; ==========================================
(use-package flycheck
  :hook (after-init . global-flycheck-mode)
  :config
  (setq flycheck-idle-change-delay 0.3))     ; Run background syntax checking smoothly without lag


;; ==========================================
;; PlantUML
;; ==========================================
;; Enable plantuml-mode for syntax highlighting
(use-package plantuml-mode
  :ensure t
  :config
  ;; Strictly define the path to the JAR downloaded in Step 2
  (setq plantuml-jar-path (expand-file-name "plantuml.jar" user-emacs-directory))
  (setq org-plantuml-jar-path plantuml-jar-path)

  ;; Force Emacs to use the local JAR file rather than pinging an external API
  (setq plantuml-default-exec-mode 'jar))

;; Tell org-babel it is allowed to execute PlantUML blocks
(with-eval-after-load 'org
  (org-babel-do-load-languages
   'org-babel-load-languages
   '((plantuml . t)
     (C . t)
     (python . t)))

  ;; Prevent Emacs from asking "Do you want to execute this?" every time you hit C-c C-c
  (setq org-confirm-babel-evaluate nil))

(provide '03-development)
;;; 03-development.el ends here
