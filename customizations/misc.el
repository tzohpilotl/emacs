;;; -*- lexical-binding: t; -*-
;; Changes all yes/no questions to y/n type
(fset 'yes-or-no-p 'y-or-n-p)

;; handle ctr+g differently when running in a terminal
(when (and my/is-flatpak (not (display-graphic-p)))
  ;; Change the terminal's hardware SIGINT character from C-g (7) to C-] (29)
  ;; so pressing C-g doesn't trigger a SIGINT that kills Flatpak's wrapper.
  (set-quit-char 29)
  ;; Ensure C-g still works as a normal keystroke for keyboard-quit
  (global-set-key (kbd "C-g") #'keyboard-quit))


;; shell scripts
(setq-default sh-basic-offset 2)
(setq-default sh-indentation 2)

;; No need for ~ files when editing
(setq create-lockfiles nil)

;; Go straight to scratch buffer on startup
(setq inhibit-startup-message t)

;; buffer stuff
(global-auto-revert-mode)
(setq global-auto-revert-non-file-buffers t)

;; version control
(setq ediff-split-window-function 'split-window-horizontally)
(setq ediff-window-setup-function 'ediff-setup-function-plain)

;; markdown
;;(require 'md-mode)
