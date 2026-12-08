;; -*- lexical-binding: t; -*-
(setq custom-file (expand-file-name "config/custom.el" user-emacs-directory))

(defun my/load-config (file)
  (condition-case err
      (load (expand-file-name file user-emacs-directory)
            nil 'nomessage)
    (error
     (display-warning 'init
                      (format "%s 加载失败：%S" file err)
                      :error))))

(my/load-config "config/config.el")
(my/load-config "config/emacs.el")
(my/load-config "config/compilation.el")
(my/load-config "config/custom.el")

(add-to-list 'load-path (expand-file-name "plugin" user-emacs-directory))
(my/load-config "config/plugin.el")
