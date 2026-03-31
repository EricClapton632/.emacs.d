;;; init-melpa.el
;;; -*- lexical-binding:t -*-


(require 'package)
(add-to-list 'package-archives '("melpa" . "http://melpa.org/packages/") t )
(package-initialize)

(use-package auto-package-update
  :ensure t
  :config
  (setq auto-package-update-delete-old-versions t))

(provide 'init-melpa)

;;; init-melpa.el ends here
