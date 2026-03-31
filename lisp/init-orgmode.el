;;; init-orgmode.el
;;; -*- lexical-binding: t -*-

(defun my/insert-inline-OCDL ()
  (interactive)
  ;; insert the pair "\(" "\)" with an extra space in between
  (insert "\\(")
  (save-excursion (insert " \\)" )))
(defun my/insert-dollar-OCDL ()
  (interactive)
  (insert "$")
  (save-excursion (insert "$" )))
   ;;;(defun my/insert-bra-OCDL ()
   ;;;  (interactive)
   ;;;  (insert "(")
   ;;; (save-excursion (insert ")" )))
   ;;;(defun my/insert-sq-bra-OCDL ()
   ;;;  (interactive)
   ;;;  (insert "[")
   ;;;  (save-excursion (insert "]" )))
   ;;;(defun my/insert-curly-bra-OCDL ()
   ;;;  (interactive)
   ;;;  (insert "{")
   ;;;  (save-excursion (insert "}" )))
   ;;;(defun my/insert-backquote ()
   ;;;  (interactive)
   ;;;  (insert "`"))

(defun my/set-org-cdlatex-extra-kbd ()
  (interactive)
  (general-define-key
   :keymaps 'org-cdlatex-mode-map
   "$"  'my/insert-inline-OCDL))
   ;;;  "("  'my/insert-bra-OCDL
   ;;; "["  'my/insert-sq-bra-OCDL
   ;;;"{"  'my/insert-curly-bra-OCDL))


(use-package org
  :ensure t
  :hook (org-mode . turn-on-org-cdlatex)
  :custom
  ;; --- 1. 编辑体验与自动化 ---
  (org-src-fontify-natively t)        ; 代码块语法高亮
  (org-confirm-babel-evaluate nil)    ; 运行代码不询问，适合 SICP 练习
  (org-footnote-auto-adjust t)        ; 脚注自动调整

  ;; --- 2. 导出设置 (解决你之前的 Listings 问题) ---
  (org-latex-src-block-backend 'minted)
  (org-latex-pdf-process '("latexmk -f -pdf -%latex -shell-escape -interaction=nonstopmode -output-directory=%o %f"))
  ;; 关键：如果你希望全局 listings 样式生效，确保此处为 nil
  (org-highlight-latex-and-related '(native latex entities script))
  (org-latex-listings-options nil)
  (org-preview-latex-default-process 'dvisvgm)
  
  :config
  ;; --- 3. 语言支持与 Babel ---
  (require 'org-tempo) ; 允许使用 <s Tab 快捷输入代码块
  (require 'ox-latex)  ; 确保导出后端已加载

  (my/set-org-cdlatex-extra-kbd)
  
  (setq org-latex-hyperref-template
	"\\hypersetup{\n pdfauthor={%a},\n pdftitle={%t},\n pdfkeywords={%k},\n pdfsubject={%d},\n pdfcreator={%c},\n pdflang={%L},\n colorlinks=true,\n linkcolor=RoyalBlue,\n urlcolor=RoyalBlue,\n linktoc=all}\n")
  
  (setq org-latex-toc-command 
        "\\begin{multicols}{2}[\\section*{\\contentsname}]
  \\makeatletter
    \\let\\chapter\\@gobbletwo
  \\tableofcontents
  \\end{multicols}
  \\clearpage\n")
  
  (setq org-latex-default-packages-alist '(("" "amsmath" t ("lualatex" "xetex"))
					   ("" "fontspec" t ("lualatex" "xetex"))
					   ("AUTO" "inputenc" t ("pdflatex")) ("T1" "fontenc" t ("pdflatex"))
					   ("" "graphicx" t) ("" "longtable" nil) ("" "wrapfig" nil)
					   ("" "rotating" nil) ("normalem" "ulem" t)
					   ("" "amsmath" t ("pdflatex")) ("" "amssymb" t ("pdflatex"))
					   ("" "hyperref" nil))) ;;; delete the `capt-of` package
  (add-to-list 'org-latex-classes
	       '("my-koma-report"
                 "\\documentclass[paper=a4, pagesize, DIV=20, english, headings=small, 11pt, titlepage=false, numbers=noendperiod]{scrreprt}
\\addtokomafont{sectioning}{\\rmfamily}"
                 ("\\chapter{%s}" . "\\chapter*{%s}")          ; * -> Chapter
                 ("\\section{%s}" . "\\section*{%s}")          ; ** -> Section
                 ("\\subsection{%s}" . "\\subsection*{%s}")    ; *** -> Subsection
                 ("\\subsubsection{%s}" . "\\subsubsection*{%s}") ; **** -> Subsubsection
                 ("\\paragraph{%s}" . "\\paragraph*{%s}")
                 ("\\subparagraph{%s}" . "\\subparagraph*{%s}")))
  
  (plist-put org-format-latex-options :scale 2.0)
  (org-babel-do-load-languages
   'org-babel-load-languages
   '((scheme     . t)
     (C          . t)
     (python     . t)
     (js         . t)
     (emacs-lisp . t)
     (shell      . t)))

  ;; --- 4. 钩子与局部变量配置 ---
  ;; 这里的 lambda 已经解耦，通过 hook 注入
  (add-hook 'org-mode-hook
            (lambda ()
	      ;; 在 Org 中输入 < 时不自动配对，方便使用 tempo 快捷键
	      (setq-local electric-pair-inhibit-predicate
                          (lambda (c)
                            (if (char-equal c ?<) t
			      (funcall (default-value 'electric-pair-inhibit-predicate) c)))))))

(setq org-agenda-files 
      (directory-files-recursively "~/note/org-note/" "\\.org$"))

(use-package org-fragtog
  :ensure t
  :hook (org-mode . org-fragtog-mode))

;;; change the appearance of orgmode icons
(use-package org-modern
  :ensure t
  :hook (org-mode . org-modern-mode)
  :config
  (set-face-attribute 'org-modern-symbol nil :family "Iosevka")
  (setq org-modern-star 'replace) ;; 自定义标题图标
  (setq org-modern-table nil) ;; 如果你觉得它的表格样式不习惯，可以关掉

  ;; Add frame borders and window dividers
  (setq
   ;; Edit settings
   org-auto-align-tags nil
   org-tags-column 0
   org-catch-invisible-edits 'show-and-error
   org-special-ctrl-a/e t
   org-insert-heading-respect-content t
   ;; Org styling, hide markup etc.
   org-hide-emphasis-markers t
   org-pretty-entities t
   org-agenda-tags-column 0
   org-ellipsis "...")
  :custom
  (global-org-modern-mode))


(provide 'init-orgmode)
;;; init-orgmode.el ends here
