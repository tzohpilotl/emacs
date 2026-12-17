;;; -*- lexical-binding: t; -*-
;; vue
(define-derived-mode my-vue-mode web-mode "myVue"
      "A major mode derived from prog-mode, for editing .vue files with LSP support.")
(add-to-list 'auto-mode-alist '("\\.vue\\'" . my-vue-mode))
(add-hook 'my-vue-mode-hook 'lsp-deferred)
(add-hook 'my-vue-mode-hook 'paredit-mode)
