;;; -*- lexical-binding: t; -*-
;; Make the Emacs mode line resemble the tmux status bar
;; (see ~/.config/tmux/modus.conf): a flat Modus-grey bar, main text in
;; fg-main, and the current buffer shown in Modus blue + bold -- the
;; analogue of tmux's current window ("fg=themeblue,bold").
;;
;; Colours are read from the active Modus palette via
;; `modus-themes-with-colors', so this stays correct across the
;; operandi/vivendi toggle (<f5>). It is re-applied on every theme load.

(defun my/tmux-like-mode-line ()
  "Restyle the mode line to match the tmux status bar."
  (when (featurep 'modus-themes)
    (modus-themes-with-colors
      ;; Active mode line: flat grey bar. Fully flat -- no 3D box and no
      ;; overline/underline edge, like tmux.
      (set-face-attribute 'mode-line nil
                           :background bg-mode-line-active
                           :foreground fg-main
                           :box nil
                           :overline 'unspecified
                           :underline nil
                           :weight 'normal)
      ;; Emacs 29+ draws the active mode line with `mode-line-active'
      ;; (Modus puts a :box border on it) -- flatten that too.
      (set-face-attribute 'mode-line-active nil
                           :background bg-mode-line-active
                           :foreground fg-main
                           :box nil
                           :overline 'unspecified
                           :underline nil
                           :weight 'normal)
      ;; Inactive windows: same shape, dimmer text.
      (set-face-attribute 'mode-line-inactive nil
                           :background bg-mode-line-inactive
                           :foreground fg-dim
                           :box nil
                           :overline 'unspecified
                           :underline nil)
      ;; Current buffer name = Modus blue + bold, like tmux's active window.
      (set-face-attribute 'mode-line-buffer-id nil
                           ;; Themes may name their own accent (tempo does).
                           :foreground (let ((accent (modus-themes-get-color-value 'accent-text t)))
                                         (if (stringp accent) accent blue))
                           :weight 'bold))))

;; Apply now, and after every Modus theme (re)load / toggle.
(add-hook 'modus-themes-after-load-theme-hook #'my/tmux-like-mode-line)
(my/tmux-like-mode-line)

;; Remove the minor-mode lighters from the mode line, keeping the major
;; mode. In Emacs 30+ the minor modes render via the `mode-line-minor-modes'
;; element of `mode-line-modes'; drop just that element.
(setq-default mode-line-modes
              (seq-remove (lambda (e) (equal e '("" mode-line-minor-modes)))
                          mode-line-modes))
