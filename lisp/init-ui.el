;;; init-ui.el
;;; lexical-binding: t -*-

;;; nerd-icons for display
(use-package nerd-icons
  :ensure t)

;;; doom-themes
(use-package doom-themes
  :ensure t
  :custom
  ;; Global settings (defaults)
  (doom-themes-enable-bold t)   ; if nil, bold is universally disabled
  (doom-themes-enable-italic t) ; if nil, italics is universally disabled
  ;; for treemacs users
  (doom-themes-treemacs-theme "doom-atom") ; use "doom-colors" for less minimal icon theme
  :config
  (load-theme 'doom-one t)

  ;; Enable flashing mode-line on errors
  (doom-themes-visual-bell-config)
  ;; Enable custom neotree theme (nerd-icons must be installed!)
  (doom-themes-neotree-config)
  ;; or for treemacs users
  (doom-themes-treemacs-config)
  ;; Corrects (and improves) org-mode's native fontification.
  (doom-themes-org-config))

;;; doom-modeline 
(use-package doom-modeline
  :ensure t
  :init (doom-modeline-mode 1)
  :custom
  (doom-modeline-icon t)
  (doom-modeline-major-mode-icon t))

;;; hide the minor mode
(use-package minions
  :ensure t
  :hook (doom-modeline-mode . minions-mode))

;;; more readable "C-h" document
(use-package helpful
  :ensure t
  :bind
  ([remap describe-function] . helpful-callable)
  ([remap describe-variable] . helpful-variable)
  ([remap describe-key]      . helpful-key)
  ([remap describe-command]  . helpful-command))

;;; dashboard for splash screen
(use-package dashboard
  :ensure t
  :init
  (require 'ansi-color)
  :config
  (dashboard-setup-startup-hook)
  (setq dashboard-banner-logo-title "That's why you should never try GNU/Emacs")
  (setq dashboard-startup-banner "~/.emacs.d/banner.txt" )
  (setq dashboard-items '((recents   . 10)
                          (bookmarks . 5)
                          (projects  . 5)
                          (agenda    . 5)
                          (registers . 5)))
  (setq dashboard-display-icons-p t)     ; display icons on both GUI and terminal
  (setq dashboard-center-content t)
  (setq dashboard-icon-type 'nerd-icons) ; use `nerd-icons' package
  (setq dashboard-set-file-icons t)
  (setq dashboard-set-heading-icons t))

;;; vertico
(use-package vertico
  :ensure t
  :custom
  (vertico-count 10)
  (vertico-cycle t)
  (vertico-resize t)
  (vertico-scroll-margin 0)
  :init
  (vertico-mode 1))

(use-package consult
  :ensure t
  :bind (("C-x b" . consult-buffer))
  :config
  (setq consult-preview-key 'any)
  )

;;; colorful delimiters enabled in prog-mode
(use-package rainbow-delimiters
  :ensure t
  :hook (prog-mode . rainbow-delimiters-mode))

;;; histroy of command
(use-package savehist
  :ensure t
  :init
  (savehist-mode 1))

;; extra information in the minibuffer
(use-package marginalia
  :ensure t
  ;; Bind `marginalia-cycle' locally in the minibuffer.  To make the binding
  ;; available in the *Completions* buffer, add it to the
  ;; `completion-list-mode-map'.
  :bind (:map minibuffer-local-map
              ("M-A" . marginalia-cycle))
  ;; The :init section is always executed.
  :init
  ;; Marginalia must be activated in the :init section of use-package such that
  ;; the mode gets enabled right away. Note that this forces loading the
  ;; package.
  (marginalia-mode 1))

;; Optionally use the `orderless' completion style.
(use-package orderless
  :ensure t
  :custom
  ;; Configure a custom style dispatcher (see the Consult wiki)
  ;; (orderless-style-dispatchers '(+orderless-consult-dispatch orderless-affix-dispatch))
  ;; (orderless-component-separator #'orderless-escapable-split-on-space)
  (completion-styles '(orderless basic))
  (completion-category-overrides '((file (styles partial-completion))))
  (completion-category-defaults nil) ;; Disable defaults, use our settings
  (completion-pcm-leading-wildcard t)) ;; Emacs 31: partial-completion behaves like substring

;;; display the key you press on the header line
(use-package keycast
  :ensure t
  :config
  (keycast-header-line-mode 1))

;;; no-fucking-littering in my user-emacs-directory
(use-package no-littering
  :ensure t)

(use-package recentf
  :after no-littering
  :demand t 
  :custom
  (recentf-exclude '(no-littering-var-directory
                     no-littering-etc-directory)) ; 屏蔽临时文件
  (recentf-max-menu-items 25)
  (recentf-max-saved-items 25)
  :bind ("C-x C-r" . 'recentf-open-files)
  :config
  (recentf-mode 1))

;;; nerd-icons for dired
(use-package nerd-icons-dired
  :ensure t
  :hook (dired-mode . nerd-icons-dired-mode))

;;; Better dired
(use-package diredfl
  :ensure t
  :hook
  (dired-mode . diredfl-mode))

;;; dired-sidebar
(use-package dired-sidebar
  :ensure t
  :bind ("<f8>" . dired-sidebar-toggle-sidebar)
  :custom
  (dired-sidebar-theme 'icons))

;;; Window management
(use-package ace-window
  :ensure t
  :bind ("M-o" . ace-window)
  :config
  (setq aw-keys '(?a ?s ?d ?f ?g ?h ?j ?k ?l)))

(use-package vterm
  :ensure t)


;;; set language environment and coding system
(set-language-environment "UTF-8")
(set-terminal-coding-system 'utf-8)
(set-keyboard-coding-system 'utf-8)
(set-buffer-file-coding-system 'utf-8)
(setq-default buffer-file-coding-system 'utf-8)

;;; font config
(set-face-attribute 'default nil :font "Iosevka Nerd Font":height 200 )
(set-fontset-font t 'han (font-spec :family "Sarasa Mono SC Nerd Font" :weight 'semi-bold))

;;; line number
(setq-default display-line-numbers-type 'relative)
(add-hook 'prog-mode-hook #'display-line-numbers-mode)

;;; basic ui setting
;;; optimize the basic appearance of emacs
(menu-bar-mode -1)
(tool-bar-mode -1)
(scroll-bar-mode -1)
(global-hl-line-mode 1)
(pixel-scroll-precision-mode 1)
(save-place-mode 1)
(setq use-short-answers t) 

;;; ido mode
(ido-mode 1)
(setq ido-everywhere t)

;;; time
(setq display-time-day-and-date t)
(display-time-mode 1)

;;; turn off the splash screen
(setq inhibit-splash-screen t)

;;; autopair mode
(electric-pair-mode 1)

;; which-key enable
(which-key-mode 1)
(setq which-key-idle-delay 0.3)
(setq which-key-idle-secondary-delay 0.05)


(provide 'init-ui)
;;; init-ui.el ends here
