;;; init-edit.el
;;; -*- lexical-binding: t -*-


(use-package avy
  :ensure t
  :bind (("M-s" . avy-goto-char-timer)
         ("C-;" . avy-goto-char-2)
         ("M-g l" . davy-goto-line)
         ("M-g w" . avy-goto-word-1))
  :custom
  ;; 设置跳转字母（建议使用左手习惯或全键盘，避开功能键）
  (avy-keys '(?a ?s ?d ?f ?g ?h ?j ?k ?l))
  ;; 跳转后将光标放在字符中心
  (avy-all-windows t) ;; 允许跨窗口跳转（非常强大！）
  (avy-background t)) ;; 跳转时背景变暗，突出显示目标字母


(use-package multiple-cursors
  :ensure t
  :config
  (global-set-key (kbd "C-S-c C-S-c") 'mc/edit-lines)
  (global-set-key (kbd "C->")         'mc/mark-next-like-this)
  (global-set-key (kbd "C-<")         'mc/mark-previous-like-this)
  (global-set-key (kbd "C-c C-<")     'mc/mark-all-like-this)
  (global-set-key (kbd "C-\"")        'mc/skip-to-next-like-this)
  (global-set-key (kbd "C-:")         'mc/skip-to-previous-like-this))

(use-package posframe
  :ensure t)

(use-package rime
  :ensure t
  :config
  (setq rime-user-data-dir "~/.config/fcitx/rime")
  (setq default-input-method "rime"
	rime-show-candidate 'posframe))

(use-package expreg
  :ensure t
  :bind
  ;; 推荐绑定到你容易按到的键，比如 C-= 或 M-i
  (("C-=" . expreg-expand)
   ("C--" . expreg-contract)))

;;; From tsoding
;;; https://github.com/rexim/dotfiles/blob/master/.emacs.rc/misc-rc.el
(defun rc/duplicate-line ()
  "Duplicate current line"
  (interactive)
  (let ((column (- (point) (point-at-bol)))
        (line (let ((s (thing-at-point 'line t)))
                (if s (string-remove-suffix "\n" s) ""))))
    (move-end-of-line 1)
    (newline)
    (insert line)
    (move-beginning-of-line 1)
    (forward-char column)))

(defun rc/insert-timestamp ()
  (interactive)
  (insert (format-time-string "(%Y%m%d-%H%M%S)" nil t)))

(global-set-key (kbd "C-x p d") 'rc/insert-timestamp)
(global-set-key (kbd "C-,") 'rc/duplicate-line)
;;; From tsoding

(provide 'init-edit)
;;; init-edit.el ends here
