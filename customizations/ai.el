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

(use-package agent-shell
  :ensure t
  :custom
  (agent-shell-anthropic-claude-acp-command
   (my/host-command (expand-file-name "~/.n/bin/node")
                    (expand-file-name "~/.n/bin/claude-agent-acp")))
  :config
  (advice-add 'agent-shell--inhibit-sleep :around #'my/agent-shell-portal-inhibit)
  (advice-add 'agent-shell--uninhibit-sleep :around #'my/agent-shell-portal-uninhibit))
