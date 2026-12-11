;; -*- lexical-binding: t; -*-
(setq custom-file (expand-file-name "config/custom.el" user-emacs-directory))
(defun load-config (name)
  (load-file (expand-file-name name user-emacs-directory)))

(load-config "config/config.el")
(load-config "config/emacs.el")
(load-config "config/compilation.el")
(load-config "config/custom.el")

(add-to-list 'load-path (expand-file-name "plugin" user-emacs-directory))
(load-config "config/plugin.el")
