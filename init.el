;;; init.el 
;;; -*- lexical-binding: t -*-

(add-to-list 'load-path (expand-file-name "lisp" user-emacs-directory))
(require 'init-melpa)

(setq custom-file (expand-file-name "custom.el" user-emacs-directory))

(require 'init-orgmode)
(require 'init-key)
(require 'init-programming)
(require 'init-latex)
(require 'init-ui)
(require 'init-edit)
(require 'init-reading)

(load-file custom-file)

(provide 'init)
;;; init.el ends here
