;; -*- lexical-binding: t; -*-
(setq custom-file "~/.emacs.d/config/custom.el")
(load-file "~/.emacs.d/config/config.el")
(load-file "~/.emacs.d/config/emacs.el")
(load-file "~/.emacs.d/config/compilation.el")
(load-file "~/.emacs.d/config/custom.el")

(add-to-list 'load-path "~/.emacs.d/plugin")
(load-file "~/.emacs.d/config/plugin.el")
