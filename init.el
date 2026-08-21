;; =========================================================
;; Package Management
;; =========================================================

(require 'package)

(setq package-enable-at-startup nil
      package-archives
      '(("melpa" . "https://melpa.org/packages/")
        ("gnu"   . "https://elpa.gnu.org/packages/")))

(package-initialize)

(require 'use-package)

(setq use-package-always-ensure t)


;; =========================================================
;; General Settings
;; =========================================================

;; UTF-8 everywhere.
(set-language-environment "UTF-8")
(prefer-coding-system 'utf-8)

;; Don't create backup or autosave files.
(setq make-backup-files nil
      auto-save-default nil)

;; Startup.
(setq inhibit-startup-screen t
      initial-scratch-message
      ";;      ／l、\n\
;;    （ﾟ､ ｡ ７  ...scratch?\n\
;;      l  ~ヽ\n\
;;      じしf_,)ノ\n\n")

;; Use y/n instead of yes/no.
(setq use-short-answers t)

;; Indentation.
(setq-default tab-width 4)


;; =========================================================
;; UI
;; =========================================================

;; Remove GUI clutter.
(menu-bar-mode -1)
(tool-bar-mode -1)
(scroll-bar-mode -1)

;; Font.
;;(set-face-attribute 'default nil
;;                    :font "JetBrainsMono Nerd Font-12")
(set-face-attribute 'default nil
                    :family "Iosevka Nerd Font Mono"
                    :height 120)

;; Minibuffer.
(setq minibuffer-auto-raise t
      resize-mini-windows nil
      max-mini-window-height 15)

;; Cursor.
(blink-cursor-mode 0)

;; Highlight current line.
(global-hl-line-mode 1)

;; Line numbers.
(setq display-line-numbers-type 'relative
      scroll-margin 7)

(global-display-line-numbers-mode 1)

;; Don't show line numbers in terminal buffers.
(dolist (hook '(term-mode-hook
               eshell-mode-hook))
  (add-hook hook
            (lambda ()
              (display-line-numbers-mode 0))))

;; Scrolling.
(setq scroll-conservatively 101
      scroll-preserve-screen-position t
      mouse-wheel-progressive-speed nil
      mouse-wheel-follow-mouse t)


;; =========================================================
;; Evil
;; =========================================================

(use-package evil
  :init
  (setq evil-want-C-u-scroll t
        evil-want-integration t
        evil-want-keybinding nil)
  :config
  (evil-mode 1))

(use-package evil-collection
  :after evil
  :config
  (evil-collection-init))

(use-package evil-surround
  :config
  (global-evil-surround-mode 1))

(use-package evil-commentary
  :config
  (evil-commentary-mode))


;; =========================================================
;; Completion & Navigation
;; =========================================================

(use-package vertico
  :init
  (vertico-mode 1)
  :custom
  (vertico-count 15)
  :config
  (add-hook 'rfn-eshadow-update-overlay-hook
            #'vertico-directory-tidy))

(use-package vertico-directory
  :ensure nil
  :after vertico
  :bind (:map vertico-map
              ("DEL" . vertico-directory-delete-char)
              ("<backspace>" . vertico-directory-delete-char)))

(use-package orderless
  :custom
  (completion-styles '(orderless basic)))

(use-package marginalia
  :init
  (marginalia-mode 1))

(use-package consult)


;; =========================================================
;; Corfu
;; =========================================================

(use-package corfu
  :custom
  (corfu-auto t)
  (corfu-auto-delay 0.1)
  (corfu-auto-prefix 2)
  (corfu-cycle t)
  (corfu-preselect 'prompt)
  :init
  (global-corfu-mode 1))


;; =========================================================
;; Which-Key
;; =========================================================

(use-package which-key
  :config
  (which-key-mode 1))


;; =========================================================
;; Leader Key
;; =========================================================

(use-package general
  :after evil
  :config
  (general-create-definer my-leader-def
    :states '(normal visual motion)
    :keymaps 'override
    :prefix "SPC"
    :global-prefix "C-SPC")

  (my-leader-def
    ;; Files
    "f"  '(:ignore t :which-key "files")
    "ff" '(find-file :which-key "find file")
    "f." '(dired :which-key "find directory")
    "fg" '(consult-ripgrep :which-key "grep")
    "fb" '(consult-buffer :which-key "buffers")
    "fs" '(save-buffer :which-key "save file")
    "fi" '(consult-imenu :which-key "symbols")

	;; Ghostel
	"t"  '(:ignore t :which-key "terminal")
	"tt" '(ghostel :which-key "terminal")
	"tq" '(popterm-toggle :which-key "quick terminal")

    ;; LSP
    "l"  '(:ignore t :which-key "lsp")
    "ld" '(xref-find-definitions :which-key "definition")
    "lr" '(xref-find-references :which-key "references")
    "li" '(xref-find-implementations :which-key "implementations")
    "ls" '(consult-imenu :which-key "document symbols")
    "lw" '(eglot-format :which-key "format")
    "la" '(eglot-code-actions :which-key "code action")
    "ln" '(eglot-rename :which-key "rename")

    ;; Projects
    "p"  '(:ignore t :which-key "projects")
    "pp" '(projectile-switch-project :which-key "switch project")
    "pf" '(projectile-find-file :which-key "find file")
    "p." '(projectile-find-dir :which-key "find directory")
	"pt" '(ghostel-project :which-key "project terminal")

    ;; Buffers
    "b"  '(:ignore t :which-key "buffers")
    "bb" '(switch-to-buffer :which-key "switch buffer")
    "bx" '(scratch-buffer :which-key "scratch buffer")
    "bd" '(kill-current-buffer :which-key "kill buffer")

    ;; Windows
    "w"  '(:ignore t :which-key "windows")
    "ww" '(other-window :which-key "other window")
    "wd" '(delete-window :which-key "delete window")

    ;; Org
    "o"  '(:ignore t :which-key "org")
    "oa" '(org-agenda :which-key "agenda")

    ;; Quit
    "q"  '(:ignore t :which-key "quit")
    "qq" '(save-buffers-kill-terminal :which-key "quit Emacs")))


;; =========================================================
;; Projects
;; =========================================================

(use-package projectile
  :init
  (projectile-mode +1)
  :custom
  (projectile-project-search-path
   '("~/Documents/university"
     "~/projects/"))
  (projectile-search-backend 'ripgrep)
  (projectile-auto-cleanup-known-projects t)
  :bind-keymap
  ("C-c p" . projectile-command-map))


;; =========================================================
;; Tree-sitter
;; =========================================================

(use-package treesit-auto
  :custom
  ;; Ask before installing a grammar.
  (treesit-auto-install 'prompt)
  :config
  (treesit-auto-add-to-auto-mode-alist 'global)
  (global-treesit-auto-mode))


;; =========================================================
;; LSP
;; =========================================================

(use-package eglot
  :ensure nil
  :hook
  ((rust-ts-mode   . eglot-ensure)
   (java-ts-mode   . eglot-ensure)
   (python-ts-mode . eglot-ensure)))


;; =========================================================
;; Terminal
;; =========================================================

(use-package ghostel
  :vc (:url "https://github.com/dakra/ghostel"
       :lisp-dir "lisp"
       :rev :newest)
  :bind
  (("C-c t" . ghostel)
   :map project-prefix-map
   ("t" . ghostel-project))
  :config
  ;; Keep terminal buffers visually clean.
  (add-hook 'ghostel-mode-hook
            (lambda ()
              (display-line-numbers-mode -1))))

(use-package evil-ghostel
  :after (ghostel evil)
  :hook (ghostel-mode . evil-ghostel-mode))

(use-package posframe
  :ensure t
  :pin gnu)

(defun my-popterm-project-root ()
  "Toggle popterm rooted at the current Projectile project."
  (interactive)
  (let ((default-directory
         (or (projectile-project-root)
             default-directory)))
    (popterm-toggle)))

(defun my-popterm-project ()
  "Open a popterm terminal rooted at the current Projectile project."
  (interactive)
  (let ((default-directory
         (or (projectile-project-root)
             default-directory)))
    (popterm-toggle)))

(use-package popterm
  :bind (("C-`" . my-popterm-project-root)
         ("C-~" . popterm-toggle-cd))
  :config
  (setq popterm-backend 'ghostel
        popterm-display-method 'fullscreen
        popterm-scope 'project
        popterm-auto-cd t)
  (popterm-global-mode 1))


;; =========================================================
;; Environment
;; =========================================================

(use-package envrc
  :config
  (envrc-global-mode))


;; =========================================================
;; Org
;; =========================================================

(use-package org
  :ensure nil
  :custom
  (org-startup-indented t)
  (org-hide-leading-stars t)
  (org-hide-emphasis-markers t)
  (org-adapt-indentation nil)
  (org-cycle-separator-lines 0)

  ;; Agenda.
  (org-agenda-files '("~/org/calendars"))
  (org-agenda-span 7)
  (org-agenda-start-day nil)
  (org-agenda-start-on-weekday nil)

  ;; Agenda formatting.
  (org-agenda-prefix-format
   '((agenda . "  %-12:c%-12t% s")
     (todo   . "  %-12:c")
     (tags   . "  %-12:c")
     (search . "  %-12:c"))))


(use-package org-modern
  :after org
  :hook
  (org-mode . org-modern-mode)
  :custom
  (org-modern-checkbox nil)
  (org-modern-star 'replace)
  (org-modern-star-list '("◉" "○" "✦" "✧" "•")))


;; ---------------------------------------------------------
;; Org Agenda Colours
;; ---------------------------------------------------------

(defface my-agenda-home
  '((t (:foreground "#282828"
        :background "#d47bd7"
        :weight bold)))
  "Face for the Home calendar.")

(defface my-agenda-classes
  '((t (:foreground "#282828"
        :background "#f9e554"
        :weight bold)))
  "Face for the University Classes calendar.")

(defface my-agenda-uni
  '((t (:foreground "#282828"
        :background "#75cd3d"
        :weight bold)))
  "Face for the University calendar.")

(defface my-agenda-assessment
  '((t (:foreground "#282828"
        :background "#ff5242"
        :weight bold)))
  "Face for the Assessment calendar.")

(defface my-agenda-weeks
  '((t (:foreground "#282828"
        :background "#cdaa8b"
        :weight bold)))
  "Face for the Weeks calendar.")


(defun my-color-agenda-categories ()
  "Apply custom faces to Org agenda calendar categories."
  (when (derived-mode-p 'org-agenda-mode)
    (save-excursion
      (goto-char (point-min))
      (while (re-search-forward
              "^\\s-*\\(home\\|classes\\|uni\\|assessment\\|weeks\\):"
              nil t)
        (let ((face
               (pcase (match-string-no-properties 1)
                 ("home"       'my-agenda-home)
                 ("classes"    'my-agenda-classes)
                 ("uni"        'my-agenda-uni)
                 ("assessment" 'my-agenda-assessment)
                 ("weeks"      'my-agenda-weeks))))
          (when face
            (let ((overlay
                   (make-overlay
                    (match-beginning 1)
                    (match-end 1)
                    (current-buffer)
                    t
                    t)))
              (overlay-put overlay 'face face)
              (overlay-put overlay 'evaporate t))))))))


(add-hook 'org-agenda-finalize-hook
          #'my-color-agenda-categories)


;; =========================================================
;; Theme
;; =========================================================

(use-package gruvbox-theme
  :config
  (load-theme 'gruvbox-dark-hard t))


;; =========================================================
;; Mode Line
;; =========================================================

(use-package mood-line
  :custom
  (mood-line-glyph-alist mood-line-glyphs-fira-code)
  :config
  (mood-line-mode 1))


;;; init.el ends here
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(org-agenda-files
   '("~/org/daily.org" "/home/jamesa/org/comp3506_assignment1_notes.org"
	 "/home/jamesa/org/calendars/assessment.org"
	 "/home/jamesa/org/calendars/classes.org"
	 "/home/jamesa/org/calendars/home.org"
	 "/home/jamesa/org/calendars/uni.org"
	 "/home/jamesa/org/calendars/weeks.org") nil nil "Customized with use-package org")
 '(package-selected-packages nil)
 '(package-vc-selected-packages
   '((ghostel :url "https://github.com/dakra/ghostel" :lisp-dir "lisp"))))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
