;;; init-reading.el
;;; -*- lexical-binding: t -*-

(use-package devdocs
  :ensure t)

(use-package info-colors
  :ensure t
  :hook (Info-mode . info-colors-fontify-node))

(use-package olivetti
  :ensure t
  :hook (Info-mode . olivetti-mode)
  :config
  (setq olivetti-body-width 100))

;;(use-package mixed-pitch
;;  :ensure t
;;  :hook
;; 在 Info 模式和 Org 模式中自动开启
;;  (Info-mode . mixed-pitch-mode)
;;  (org-mode . mixed-pitch-mode))

(use-package visual-fill-column
  :ensure t
  :hook (Info-mode . (lambda ()
                       (setq visual-fill-column-width 85) ; 限制在 85 列
                       (setq visual-fill-column-center-text t) ; 居中显示
                       (visual-fill-column-mode 1)
                       (visual-line-mode 1)
                       (setq-local adaptive-fill-mode nil)))) ; 依然禁用那个坏事的缩进逻辑

(provide 'init-reading)
;;; init-reading.el ends here
