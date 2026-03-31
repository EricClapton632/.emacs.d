;;; init-programming.el
;;; -*- lexical-binding: t -*-

(use-package treesit-auto
  :ensure t
  :custom
  (treesit-auto-install t)
  :config
  (treesit-auto-add-to-auto-mode-alist 'all)
  (global-treesit-auto-mode))

(use-package eglot
  :ensure nil
  :hook
  (prog-mode . eglot-ensure)
  :config
  (setq eglot-send-changes-idle-time 0.1)
  )

(use-package corfu
  :ensure t
  :custom
  (corfu-auto t)                 ;; 开启自动补全
  (corfu-auto-delay 0.1)         ;; 延迟 0.1 秒显示
  (corfu-auto-prefix 2)          ;; 输入 2 个字符后开始补全
  (corfu-cycle t)                ;; 循环选择
  (corfu-quit-at-boundary 'separator) ;; 配合 Orderless 使用时很有用
  :init
  (global-corfu-mode))


;; 选配：让 Corfu 在终端 (Terminal) 中也能工作
(use-package corfu-terminal
  :ensure t
  :unless (display-graphic-p)
  :config
  (corfu-terminal-mode 1))

;; 强烈建议：配合 Kind-icon，让补全列表显示图标
(use-package kind-icon
  :ensure t
  :after corfu
  :custom
  (kind-icon-default-face 'corfu-default) ; 适配主题
  :config
  (add-to-list 'corfu-margin-formatters #'kind-icon-margin-formatter))

(use-package apheleia
  :ensure t
  :config
  ;; 开启全局自动格式化
  (apheleia-global-mode +1)
  ;; 自定义格式化器示例 (如果你有特殊需求)
  ;; 默认情况下它已经内置了 clang-format, black, prettier 等常用工具
  (setf (alist-get 'clang-format apheleia-formatters)
        '("clang-format" "-style={IndentWidth: 4}"))
  )

(use-package project
  :ensure nil ;; 内置包不需要下载
  :bind (("C-x p f" . project-find-file) ;; 找项目文件
         ("C-x p b" . consult-project-buffer) ;; 结合 Consult 预览项目 Buffer
         ("C-x p s" . consult-ripgrep)) ;; 结合 Consult 搜索项目文本
  :config
  ;; 增加对某些非 Git 项目的识别（例如只有 Makefile 的项目）
  (setq project-vc-extra-root-markers '(".project" "Makefile" "package.json")))

(use-package geiser
  :ensure t
  :config
  (setq geiser-active-implementations '(racket)))

(use-package geiser-racket
  :ensure t)

(use-package sicp
  :ensure t)

(use-package magit
  :ensure t
  :bind("C-x g" . magit-status))

(provide 'init-programming)
;;; init-programming.el ends here

