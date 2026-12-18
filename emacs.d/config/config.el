;; -*- lexical-binding: t; -*-

;; 自动安装扩展
(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
(add-to-list 'package-archives '("gnu" . "https://elpa.gnu.org/packages/") t)
(package-initialize)

;; 关闭保存的一些设置
(setq make-backup-files nil
      auto-save-default nil
      create-lockfiles nil)

;; 去除bar栏,menu栏,滑动栏,标题栏
(tool-bar-mode -1)
(menu-bar-mode -1)
(scroll-bar-mode -1)

;; 关闭启动页
(setq inhibit-startup-screen t)

;; 设置背景透明
(dolist (p '((undecorated . t)
             (alpha-background . 80)))
  (add-to-list 'default-frame-alist p)
  (add-to-list 'initial-frame-alist p))

;; 设置行号
(global-display-line-numbers-mode 1)

;; 设置字体
(set-face-attribute 'default nil :family "Fira Code" :height 210)

;; 改光标
(setq-default cursor-type 'bar)

;; 取消响铃
(setq ring-bell-function #'ignore)

;; 翻页
;;(setq next-screen-context-lines 13)

;; 补全
(electric-pair-mode 1)

;; gdb模式增强
(setq gdb-many-windows t)

;; 追踪链接
(setq find-file-visit-truename t)

;; 自动检测外部文件改动
(global-auto-revert-mode 1)

;; 双窗移动文件
(setq dired-dwim-target t)

;; 缓冲区去除ANSI码
;; (add-hook 'compilation-filter-hook
;;           (lambda () (ansi-color-apply-on-region (point-min) (point-max))))

(defun final-init ()
  ;; 包索引为空时刷新
  (unless package-archive-contents
    (package-refresh-contents))

  ;; 自动安装 custom.el 里记录的包
  (package-install-selected-packages t)

  ;; yasnippet
  (yas-global-mode 1)
  )
(add-hook 'after-init-hook 'final-init)
