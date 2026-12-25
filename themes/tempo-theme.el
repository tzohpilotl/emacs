;;; tempo-theme.el --- Warm off-white theme with an orange accent  -*- lexical-binding: t; -*-

;; Colours come from tempo-theme/tokens.css, the stylesheet shared by the
;; tempo and pocoapoco apps.  tokens.css defines neutrals, orange, green
;; and red; the other hues are the pie-chart colours from tempo, darkened
;; to read as text.  The raw accent #f05500 is only 2.8:1 on the
;; background, so it is used for the cursor and tints, and text uses a
;; darker shade of it (`accent-text').
;;
;; Built on modus-themes, so every face Modus covers is covered here and
;; `modus-themes-with-colors' (see customizations/status.el) works.
;; Matching terminal/desktop palette: `tempo' in ~/.local/bin/theme.
;;
;; Load with: (modus-themes-load-theme 'tempo)

;;; Code:

(require 'modus-themes)

(defvar tempo-palette-user nil
  "Extra palette entries for `tempo'.")

(defvar tempo-palette-overrides nil
  "Palette overrides for `tempo'.")

(defconst tempo-palette
  (let ((colors
         '(
    ;; Design tokens
    (bg-main                    "#eae7e0")
    (bg-dim                     "#e1ddd6")
    (bg-active                  "#c8c4bd")
    (bg-inactive                "#d6d2cc")
    (fg-main                    "#1c1810")
    (fg-dim                     "#5d5a56")
    (fg-alt                     "#4e4b47")
    (border                     "#b0aca6")

    (red                        "#a92d22")
    (red-warmer                 "#a03900")
    (red-cooler                 "#aa283e")
    (red-faint                  "#8d251d")
    (red-intense                "#c43428")
    (green                      "#236731")
    (green-warmer               "#236731")
    (green-cooler               "#1a636f")
    (green-faint                "#1e5629")
    (green-intense              "#2a7a3a")
    (yellow                     "#71561b")
    (yellow-warmer              "#a03900")
    (yellow-cooler              "#71561b")
    (yellow-faint               "#5f4816")
    (yellow-intense             "#f0a500")
    (blue                       "#2758a8")
    (blue-warmer                "#2758a8")
    (blue-cooler                "#214a8d")
    (blue-faint                 "#214a8d")
    (blue-intense               "#3b82f6")
    (magenta                    "#6739d1")
    (magenta-warmer             "#8e2134")
    (magenta-cooler             "#6739d1")
    (magenta-faint              "#562bb7")
    (magenta-intense            "#8b5cf6")
    (cyan                       "#1a636f")
    (cyan-warmer                "#2758a8")
    (cyan-cooler                "#1a636f")
    (cyan-faint                 "#16525c")
    (cyan-intense               "#06b6d4")

    ;; Uncommon accents
    (rust                       "#a03900")
    (gold                       "#71561b")
    (olive                      "#236731")
    (slate                      "#214a8d")
    (indigo                     "#562bb7")
    (maroon                     "#8e2134")
    (pink                       "#aa283e")

    ;; Accent backgrounds: hue blended over bg-main
    (bg-red-intense             "#db9f96")
    (bg-green-intense           "#9dbb9e")
    (bg-yellow-intense          "#eccd86")
    (bg-blue-intense            "#a4bfe9")
    (bg-magenta-intense         "#c4afe9")
    (bg-cyan-intense            "#8fd3db")
    (bg-red-subtle              "#e2c0b8")
    (bg-green-subtle            "#c0cfbb")
    (bg-yellow-subtle           "#ebd8af")
    (bg-blue-subtle             "#c4d1e5")
    (bg-magenta-subtle          "#d5c8e5")
    (bg-cyan-subtle             "#b8dcdd")
    (bg-red-nuanced             "#e6d5ce")
    (bg-green-nuanced           "#d7dccf")
    (bg-yellow-nuanced          "#ebe0ca")
    (bg-blue-nuanced            "#d8dde2")
    (bg-magenta-nuanced         "#e0d9e2")
    (bg-cyan-nuanced            "#d3e2df")

    ;; Accent background/foreground pairs
    (bg-clay                    "#e3c7bf")
    (fg-clay                    "#622219")
    (bg-ochre                   "#ebdbb8")
    (fg-ochre                   "#463716")
    (bg-lavender                "#d9cee4")
    (fg-lavender                "#422870")
    (bg-sage                    "#c7d3c2")
    (fg-sage                    "#204020")

    ;; Surfaces
    (bg-completion              "#ebc7af")
    (bg-popup                   "#e1ddd6")
    (bg-hover                   "#d6d2cc")
    (bg-hover-secondary         "#ebd8ca")
    (bg-hl-line                 "#e1ddd6")
    (bg-region                  "#ebc7af")
    (bg-mode-line-active        "#d6d2cc")
    (border-mode-line-active    "#78746e")
    (bg-mode-line-inactive      "#e1ddd6")
    (fg-mode-line-inactive      "#5d5a56")
    (border-mode-line-inactive  "#b0aca6")
    (modeline-err               "#8d251d")
    (modeline-warning           "#5f4816")
    (modeline-info              "#214a8d")
    (bg-tab-bar                 "#e1ddd6")
    (bg-tab-current             "#eae7e0")
    (bg-tab-other               "#d6d2cc")
    (bg-paren-match             "#ecad86")
    (bg-paren-expression        "#ebd8ca")

    ;; Diffs
    (bg-added                   "#c7d3c2")
    (bg-added-faint             "#d7dccf")
    (bg-added-refine            "#adc4ab")
    (bg-added-fringe            "#649b6c")
    (fg-added                   "#204724")
    (fg-added-intense           "#236731")
    (bg-changed                 "#ebdbb8")
    (bg-changed-faint           "#ebe0ca")
    (bg-changed-refine          "#ecd298")
    (bg-changed-fringe          "#eeb943")
    (fg-changed                 "#4f3d17")
    (fg-changed-intense         "#71561b")
    (bg-removed                 "#e3c7bf")
    (bg-removed-faint           "#e6d5ce")
    (bg-removed-refine          "#deaea5")
    (bg-removed-fringe          "#cf6a5f")
    (fg-removed                 "#71251b")
    (fg-removed-intense         "#a92d22")
    (bg-diff-context            "#e1ddd6")

    ;; Mappings
    (accent                     "#f05500")
    (accent-text                "#a03900")
    (cursor                     accent)
    (accent-0                   accent-text)
    (accent-1                   blue)
    (accent-2                   magenta)
    (accent-3                   cyan)
    (fg-completion-match-0      accent-text)
    (fg-completion-match-1      blue)
    (fg-completion-match-2      magenta)
    (fg-completion-match-3      cyan)
    (keybind                    accent-text)
    (fg-prompt                  accent-text)
    (keyword                    accent-text)
    (builtin                    magenta)
    (string                     green)
    (docstring                  fg-dim)
    (comment                    fg-dim)
    (constant                   blue)
    (fnname                     blue)
    (fnname-call                fg-main)
    (type                       cyan)
    (variable                   fg-main)
    (variable-use               fg-main)
    (property                   cyan)
    (preprocessor               red)
    (fg-link                    accent-text)
    (underline-link             accent-text)
    (bg-search-current          bg-yellow-intense)
    (bg-search-lazy             bg-yellow-subtle)
    (fg-heading-0               fg-main)
    (fg-heading-1               accent-text)
    (fg-heading-2               fg-main)
    (fg-heading-3               blue)
    (fg-heading-4               cyan)
    (fg-heading-5               magenta)
    (fg-heading-6               green)
    )))
    ;; Anything not named above falls back to Modus Operandi.  Drop the
    ;; duplicates: `modus-themes-with-colors' lets later entries win.
    (append colors
            (seq-remove (lambda (entry) (assq (car entry) colors))
                        modus-themes-operandi-palette)))
  "Palette of the `tempo' theme.")

(defconst tempo-custom-faces
  '()
  "Faces that differ from the Modus defaults.")

(modus-themes-theme
 'tempo
 'tempo-themes
 "Warm off-white theme with an orange accent."
 'light
 'tempo-palette
 'tempo-palette-user
 'tempo-palette-overrides
 'tempo-custom-faces)

;;; tempo-theme.el ends here
