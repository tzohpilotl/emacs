;;; -*- lexical-binding: t; -*-
(require 'dbus)

(defvar my/portal-inhibit-handles (make-hash-table :test 'equal))

(defun my/agent-shell-portal-inhibit (orig-fn &rest args)
  "Use org.freedesktop.portal.Inhibit instead of system-sleep in Flatpak."
  (if (and (eq system-type 'gnu/linux)
           my/is-flatpak)
      (condition-case nil
          (let* ((buf (current-buffer))
                 ;; Flag 4 = Suspend (blocks idle sleep, allows screen blanking)
                 (handle (dbus-call-method
                          :session
                          "org.freedesktop.portal.Desktop"
                          "/org/freedesktop/portal/desktop"
                          "org.freedesktop.portal.Inhibit"
                          "Inhibit"
                          ""
                          4
                          '(:array (:dict-entry "reason" (:variant :string "agent-shell turn in progress"))))))
            (puthash buf handle my/portal-inhibit-handles))
        (error (message "Portal sleep inhibit unavailable")))
    (apply orig-fn args)))

(defun my/agent-shell-portal-uninhibit (orig-fn &rest args)
  "Release the XDG Desktop Portal sleep inhibitor for the current buffer."
  (if-let* ((handle (gethash (current-buffer) my/portal-inhibit-handles)))
      (progn
        (remhash (current-buffer) my/portal-inhibit-handles)
        (ignore-errors
          (dbus-call-method
           :session
           "org.freedesktop.portal.Desktop"
           handle
           "org.freedesktop.portal.Request"
           "Close")))
    (apply orig-fn args)))

(use-package shell-maker
  :ensure t)

(use-package acp
  :ensure t)

(use-package agent-shell
  :after (shell-maker acp)
  :ensure t
  :custom
  (agent-shell-anthropic-claude-acp-command
   ;; Derive from N_PREFIX (imported from the shell by exec-path-from-shell,
   ;; init.el) so the shared config works on each machine's own `n' prefix
   ;; (~/.local here, ~/.n elsewhere). Absolute paths are required because
   ;; `my/host-command' may run these via `flatpak-spawn --host'.
   (let ((n-prefix (or (getenv "N_PREFIX") (expand-file-name "~/.local"))))
     (my/host-command (expand-file-name "bin/node" n-prefix)
                      (expand-file-name "bin/claude-agent-acp" n-prefix))))
  :config
  (advice-add 'agent-shell--inhibit-sleep :around #'my/agent-shell-portal-inhibit)
  (advice-add 'agent-shell--uninhibit-sleep :around #'my/agent-shell-portal-uninhibit))
