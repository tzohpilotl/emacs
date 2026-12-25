;;; tempo-tui-theme.el --- Parchment monochrome theme  -*- lexical-binding: t; -*-

;; Colours come from tempo-theme/tokens.css, the stylesheet shared by the
;; tempo and pocoapoco apps.  This is the data-theme="tui" variant: ink on
;; parchment, with colour only for success and danger.  Syntax is told
;; apart by weight rather than hue.
;;
;; Built on modus-themes, so every face Modus covers is covered here and
;; `modus-themes-with-colors' (see customizations/status.el) works.
;; Matching terminal/desktop palette: `tempo-tui' in ~/.local/bin/theme.
;;
;; Load with: (modus-themes-load-theme 'tempo-tui)

;;; Code:

(require 'modus-themes)

(defvar tempo-tui-palette-user nil
  "Extra palette entries for `tempo-tui'.")

(defvar tempo-tui-palette-overrides nil
  "Palette overrides for `tempo-tui'.")

(defconst tempo-tui-palette
  (let ((colors
         '(
    ;; Design tokens
    (bg-main                    "#ebe6d9")
    (bg-dim                     "#dedad0")
    (bg-active                  "#c4c0b6")
    (bg-inactive                "#d2cec4")
    (fg-main                    "#1c180e")
    (fg-dim                     "#5a564e")
    (fg-alt                     "#4c4840")
    (border                     "#908c86")

    (red                        "#7a1818")
    (red-warmer                 "#7a1818")
    (red-cooler                 "#7a1818")
    (red-faint                  "#7a1818")
    (red-intense                "#7a1818")
    (green                      "#1a401e")
    (green-warmer               "#1a401e")
    (green-cooler               "#1a401e")
    (green-faint                "#1a401e")
    (green-intense              "#1a401e")
    (yellow                     "#4c4840")
    (yellow-warmer              "#4c4840")
    (yellow-cooler              "#4c4840")
    (yellow-faint               "#4c4840")
    (yellow-intense             "#4c4840")
    (blue                       "#4c4840")
    (blue-warmer                "#4c4840")
    (blue-cooler                "#4c4840")
    (blue-faint                 "#4c4840")
    (blue-intense               "#4c4840")
    (magenta                    "#4c4840")
    (magenta-warmer             "#4c4840")
    (magenta-cooler             "#4c4840")
    (magenta-faint              "#4c4840")
    (magenta-intense            "#4c4840")
    (cyan                       "#4c4840")
    (cyan-warmer                "#4c4840")
    (cyan-cooler                "#4c4840")
    (cyan-faint                 "#4c4840")
    (cyan-intense               "#4c4840")

    ;; Uncommon accents
    (rust                       "#4c4840")
    (gold                       "#4c4840")
    (olive                      "#4c4840")
    (slate                      "#4c4840")
    (indigo                     "#4c4840")
    (maroon                     "#4c4840")
    (pink                       "#4c4840")

    ;; Accent backgrounds: hue blended over bg-main
    (bg-red-intense             "#be948c")
    (bg-green-intense           "#97a48e")
    (bg-yellow-intense          "#aba79c")
    (bg-blue-intense            "#aba79c")
    (bg-magenta-intense         "#aba79c")
    (bg-cyan-intense            "#aba79c")
    (bg-red-subtle              "#d2b9af")
    (bg-green-subtle            "#bdc1b0")
    (bg-yellow-subtle           "#c8c3b7")
    (bg-blue-subtle             "#c8c3b7")
    (bg-magenta-subtle          "#c8c3b7")
    (bg-cyan-subtle             "#c8c3b7")
    (bg-red-nuanced             "#e0d1c6")
    (bg-green-nuanced           "#d6d5c6")
    (bg-yellow-nuanced          "#dbd6ca")
    (bg-blue-nuanced            "#dbd6ca")
    (bg-magenta-nuanced         "#dbd6ca")
    (bg-cyan-nuanced            "#dbd6ca")

    ;; Accent background/foreground pairs
    (bg-clay                    "#d7c1b6")
    (fg-clay                    "#4b1813")
    (bg-ochre                   "#cecabd")
    (fg-ochre                   "#343027")
    (bg-lavender                "#cecabd")
    (fg-lavender                "#343027")
    (bg-sage                    "#c5c8b7")
    (fg-sage                    "#1b2c16")

    ;; Surfaces
    (bg-completion              "#bdb9ac")
    (bg-popup                   "#dedad0")
    (bg-hover                   "#d2cec4")
    (bg-hover-secondary         "#d6d1c5")
    (bg-hl-line                 "#dedad0")
    (bg-region                  "#bdb9ac")
    (bg-mode-line-active        "#d2cec4")
    (border-mode-line-active    "#6a6660")
    (bg-mode-line-inactive      "#dedad0")
    (fg-mode-line-inactive      "#5a564e")
    (border-mode-line-inactive  "#908c86")
    (modeline-err               "#7a1818")
    (modeline-warning           "#4c4840")
    (modeline-info              "#4c4840")
    (bg-tab-bar                 "#dedad0")
    (bg-tab-current             "#ebe6d9")
    (bg-tab-other               "#d2cec4")
    (bg-paren-match             "#989488")
    (bg-paren-expression        "#d6d1c5")

    ;; Diffs
    (bg-added                   "#c5c8b7")
    (bg-added-faint             "#d6d5c6")
    (bg-added-refine            "#a8b19d")
    (bg-added-fringe            "#597256")
    (fg-added                   "#1b3018")
    (fg-added-intense           "#1a401e")
    (bg-changed                 "#cecabd")
    (bg-changed-faint           "#dbd6ca")
    (bg-changed-refine          "#b8b3a8")
    (bg-changed-fringe          "#7c776e")
    (fg-changed                 "#39352c")
    (fg-changed-intense         "#4c4840")
    (bg-removed                 "#d7c1b6")
    (bg-removed-faint           "#e0d1c6")
    (bg-removed-refine          "#c7a49b")
    (bg-removed-fringe          "#9c5652")
    (fg-removed                 "#541814")
    (fg-removed-intense         "#7a1818")
    (bg-diff-context            "#dedad0")

    ;; Mappings
    (accent-text                fg-main)
    (cursor                     fg-main)
    (accent-0                   fg-main)
    (accent-1                   fg-alt)
    (accent-2                   fg-dim)
    (accent-3                   fg-main)
    (fg-completion-match-0      fg-main)
    (fg-completion-match-1      fg-alt)
    (fg-completion-match-2      fg-dim)
    (fg-completion-match-3      fg-main)
    (keybind                    fg-main)
    (fg-prompt                  fg-main)
    (keyword                    fg-main)
    (builtin                    fg-main)
    (string                     fg-alt)
    (docstring                  fg-dim)
    (comment                    fg-dim)
    (constant                   fg-alt)
    (fnname                     fg-main)
    (fnname-call                fg-main)
    (type                       fg-main)
    (variable                   fg-main)
    (variable-use               fg-main)
    (property                   fg-main)
    (preprocessor               fg-alt)
    (fg-link                    fg-main)
    (underline-link             fg-main)
    (bg-search-current          bg-yellow-intense)
    (bg-search-lazy             bg-yellow-subtle)
    (fg-heading-0               fg-main)
    (fg-heading-1               fg-main)
    (fg-heading-2               fg-main)
    (fg-heading-3               fg-main)
    (fg-heading-4               fg-alt)
    (fg-heading-5               fg-alt)
    (fg-heading-6               fg-alt)
    )))
    ;; Anything not named above falls back to Modus Operandi.  Drop the
    ;; duplicates: `modus-themes-with-colors' lets later entries win.
    (append colors
            (seq-remove (lambda (entry) (assq (car entry) colors))
                        modus-themes-operandi-palette)))
  "Palette of the `tempo-tui' theme.")

(defconst tempo-tui-custom-faces
  '(
    `(font-lock-keyword-face ((,c :inherit bold :foreground ,keyword)))
    `(font-lock-function-name-face ((,c :inherit bold :foreground ,fnname))))
  "Faces that differ from the Modus defaults.")

(modus-themes-theme
 'tempo-tui
 'tempo-themes
 "Parchment monochrome theme."
 'light
 'tempo-tui-palette
 'tempo-tui-palette-user
 'tempo-tui-palette-overrides
 'tempo-tui-custom-faces)

;;; tempo-tui-theme.el ends here
