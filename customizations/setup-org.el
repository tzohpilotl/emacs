;;; -*- lexical-binding: t; -*-
;; useful in any buffer
(global-set-key (kbd "C-c l") #'org-store-link)
(global-set-key (kbd "C-c a") #'org-agenda)
(global-set-key (kbd "C-c c") #'org-capture)

;; window splitting
(setq org-src-window-setup 'current-window)

(setq org-startup-with-inline-images t)

(setq org-log-into-drawer "LOGBOOK")
(setq org-directory "~/Documents/org")
(setq org-agenda-files (list (concat org-directory "/todo.org")))
(setq org-default-notes-file (concat org-directory "/notes.org"))
(setq org-capture-templates
      `(("t" "Todo" entry (file+headline ,(concat org-directory "/todo.org") "Todo")
         "* TODO %?
:PROPERTIES:
:CAPTURED: %U
:END: 
%i\n  %a")
        ("j" "Journal" entry (file+olp+datetree ,(concat org-directory "/journal.org"))
         "* %?\nEntered on %U\n  %i\n  %a\n")))
(setq org-todo-keywords
      '((sequence "TODO(t)" "WAIT(w@/!)" "|" "DONE(d!)" "CANCELED(c@)")))

(setq org-roam-directory (file-truename "~/Documents/org-roam"))
(org-roam-db-autosync-mode)

(setq org-latex-compiler "xelatex")

;; org-babel
(org-babel-do-load-languages
 'org-babel-load-languages
 '((python . t) (lisp . t)))

(setq inferior-lisp-program
      (if my/is-flatpak
          "flatpak-spawn --host /usr/bin/sbcl"
        "sbcl"))
