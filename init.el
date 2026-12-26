;;; -*- lexical-binding: t; -*-
;;;;
;; Packages
;;;;

;; Define package repositories
(require 'package)
(add-to-list 'package-archives
             '("tromey" . "http://tromey.com/elpa/") t)
(add-to-list 'package-archives
             '("gnu" . "https://elpa.gnu.org/packages/") t)
(add-to-list 'package-archives
             '("nongnu" . "https://elpa.nongnu.org/nongnu/") t)
(add-to-list 'package-archives
             '("melpa" . "https://melpa.org/packages/") t)
(add-to-list 'package-archives
             '("melpa-stable" . "https://stable.melpa.org/packages/") t)

(add-to-list 'package-pinned-packages '(cider . "melpa-stable") t)
(add-to-list 'package-pinned-packages '(magit . "melpa-stable") t)


;; Load and activate emacs packages. Do this first so that the
;; packages are loaded before you start trying to modify them.
;; This also sets the load path.
(package-initialize)

;; Download the ELPA archive description if needed.
;; This informs Emacs about the latest versions of all packages, and
;; makes them available for download.
(when (not package-archive-contents)
  (package-refresh-contents))

;; Define he following variables to remove the compile-log warnings
;; when defining ido-ubiquitous
;; (defvar ido-cur-item nil)
;; (defvar ido-default-item nil)
;; (defvar ido-cur-list nil)
;; (defvar predicate nil)
;; (defvar inherit-input-method nil)

;; The packages you want installed. You can also install these
;; manually with M-x package-install
;; Add in your own as you wish:
(defvar my-packages
  '(
    ;; makes handling lisp expressions much, much easier
    ;; Cheatsheet: http://www.emacswiki.org/emacs/PareditCheatsheet
    paredit

    ;; key bindings and code colorization for Clojure
    ;; https://github.com/clojure-emacs/clojure-mode
    clojure-mode

    ;; extra syntax highlighting for clojure
    clojure-mode-extra-font-locking

    ;; integration with a Clojure REPL
    ;; https://github.com/clojure-emacs/cider
    cider

    ;; Enhances M-x to allow easier execution of commands. Provides
    ;; a filterable list of possible commands in the minibuffer
    ;; http://www.emacswiki.org/emacs/Smex
    smex

    ;; web
    web-mode
    typescript-mode
    tagedit

    ;; lua
    lua-mode

    ;; project navigation
    projectile
    ivy
    ivy-hydra
    counsel

    ;; colorful parenthesis matching
    rainbow-delimiters

    ;; writing
    jinx

    ;; git integration
    magit

    ;; org
    org-roam
    slime

    ;; markdown
    markdown-mode

    ;; cosmetic
    svg-tag-mode
    spacemacs-theme
    modus-themes
    ))

;; On OS X, an Emacs instance started from the graphical user
;; interface will have a different environment than a shell in a
;; terminal window, because OS X does not run a shell during the
;; login. Obviously this will lead to unexpected results when
;; calling external utilities like make from Emacs.
;; This library works around this problem by copying important
;; environment variables from the user's shell.
;; https://github.com/purcell/exec-path-from-shell
;; (if (eq system-type 'darwin)
    ;; (add-to-list 'my-packages 'exec-path-from-shell))

(add-to-list 'my-packages 'exec-path-from-shell)

(dolist (p my-packages)
  (when (not (package-installed-p p))
    (package-install p)))

;; Also run under a daemon: at `--daemon' startup `window-system' is nil, so a
;; bare window-system check would skip this and leave PATH/N_PREFIX unimported
;; for every client frame (agent-shell could not find node, etc.).
(when (or (daemonp) (memq window-system '(mac ns x pgtk)))
  (require 'exec-path-from-shell)
  ;; CRUCIAL FOR LINUX: Tells Emacs to read files like .bashrc/.zshrc properly
  (setq exec-path-from-shell-arguments '("-l" "-i")) 
  
  (exec-path-from-shell-copy-envs '("PATH" "N_PREFIX"))
  (exec-path-from-shell-initialize))

;; Place downloaded elisp files in ~/.config/emacs/vendor. You'll then be able
;; to load them.
;;
;; For example, if you download yaml-mode.el to ~/.config/emacs/vendor,
;; then you can add the following code to this file:
;;
;; (require 'yaml-mode)
;; (add-to-list 'auto-mode-alist '("\\.yml$" . yaml-mode))
;; 
;; Adding this code will make Emacs enter yaml mode whenever you open
;; a .yml file
(add-to-list 'load-path "~/.config/emacs/vendor")
;;(add-to-list 'load-path "~/.config/emacs/vendor/md-mode")

;;;;
;; Customization
;;;;

;; Add a directory to our load path so that when you `load` things
;; below, Emacs knows where to look for the corresponding file.
(add-to-list 'load-path "~/.config/emacs/customizations")

;; Detect whether Emacs is running inside a Flatpak sandbox.  Must be
;; defined before the customizations below are loaded.
(defconst my/is-flatpak
  (or (file-exists-p "/.flatpak-info")
      (getenv "FLATPAK_ID"))
  "Non-nil when Emacs runs inside a Flatpak sandbox.")

(defun my/host-command (&rest argv)
  "Return ARGV, prefixed with `flatpak-spawn --host' inside Flatpak."
  (if my/is-flatpak
      (append '("flatpak-spawn" "--host") argv)
    argv))

;; Sets up exec-path-from-shell so that Emacs will use the correct
;; environment variables
(load "shell-integration.el")

;; These customizations make it easier for you to navigate files,
;; switch buffers, and choose options from the minibuffer.
(load "navigation.el")

;; These customizations change the way emacs looks and disable/enable
;; some user interface elements
(load "ui.el")

;; Mode line styled after the tmux status bar (needs modus-themes from ui.el).
(load "status.el")

(load "host-local.el" t)

;;(load "tags.el")

;; These customizations make editing a bit nicer.
(load "editing.el")

;; AI integrations
(load "ai.el")

;; Hard-to-categorize customizations
(load "misc.el")

;; For editing lisps
(load "elisp-editing.el")

;; Langauage-specific
(load "setup-clojure.el")
(load "setup-js.el")
(load "setup-vue.el")
(load "setup-org.el")
(load "setup-c.el")

(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(coffee-tab-width 2)
 '(markdown-command "/usr/bin/pandoc")
 '(org-modules
   '(ol-bbdb ol-bibtex ol-docview ol-doi ol-eww ol-gnus org-habit ol-info ol-irc ol-mhe ol-rmail ol-w3m))
 '(package-selected-packages
   '(agent-shell cider clojure-mode-extra-font-locking counsel exec-path-from-shell htmlize
                 ido-completing-read+ ivy-hydra jinx lsp-ui lua-mode magit modus-themes org-roam
                 paredit projectile rainbow-delimiters setup slime smex spacemacs-theme svg-tag-mode
                 tagedit typescript-mode vue-mode web-mode))
 '(safe-local-variable-values
   '((eglot-ignored-server-capabilities :inlayHintProvider :semanticTokensProvider)
     (org-confirm-babel-evaluate))))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
