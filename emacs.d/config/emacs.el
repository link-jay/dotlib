;; -*- lexical-binding: t; -*-

;; 全局快捷键
(defun my/run-compile () (interactive)
       (recompile)
       (select-window (get-buffer-window "*compilation*")))

(defun my/shut-window () (interactive)
       (kill-buffer)
       (when (> (count-windows) 1)
	   (delete-window)))

(defun my/open-newline() (interactive)
       (beginning-of-line) (open-line 1))

(defun my/transpose-to-next-line () (interactive)
       (next-line) (transpose-lines 1) (backward-char))

(defun my/transpose-to-prev-line () (interactive)
       (next-line) (transpose-lines -1) (backward-char))

(defun my/repeat-current-line () (interactive)
  (let ((line (buffer-substring-no-properties
               (line-beginning-position) (line-end-position))))
    (end-of-line) (newline) (insert line)))

(defun my/tmp-run-command (cmd)
  (interactive "scommand: ")
  (let ((original-command compile-command))
    (compile cmd)
    (setq compile-command original-command))
  (select-window (get-buffer-window "*compilation*")))

(global-set-key (kbd "C-h") (kbd "DEL"))
(global-set-key (kbd "C-S-h") 'help)
(global-set-key (kbd "C-z") 'universal-argument)
(global-set-key (kbd "C-u") (kbd "M-0 C-k"))
(global-set-key (kbd "C-w") (kbd "M-DEL"))
(global-set-key (kbd "C-c x") 'kill-region)
(global-set-key (kbd "C-c c") 'kill-ring-save)
(global-set-key (kbd "C-c v") 'my/repeat-current-line)
(global-set-key (kbd "<f2>") 'compile)
(global-set-key (kbd "<f5>") 'my/run-compile)
(global-set-key (kbd "S-<f2>") 'my/tmp-run-command)
(global-set-key (kbd "<f12>") 'gdb)
(global-set-key (kbd "C-<f12>") 'gdb-many-windows)
(global-set-key (kbd "M-g i") (kbd "M-x imenu RET"))
(global-set-key (kbd "C-x b") 'mode-line-other-buffer)
(global-set-key (kbd "C-x C-b") 'buffer-menu-other-window)
(global-set-key (kbd "C-x k") 'my/shut-window)
(global-set-key (kbd "C-o") 'my/open-newline)
(global-set-key (kbd "M-n") 'my/transpose-to-next-line)
(global-set-key (kbd "M-p") 'my/transpose-to-prev-line)

;; 模式快捷键
(defun my/mode-open-newline () (interactive)
 (indent-for-tab-command)
 (my/open-newline)
 (indent-for-tab-command))

(dolist (mode-hook '(c-mode-hook
		c++-mode-hook
		lua-mode-hook
		mhtml-mode-hook
		graphviz-dot-mode-hook
		zig-mode-hook))
  (add-hook mode-hook
	    (lambda () (local-set-key (kbd "C-o") 'my/mode-open-newline))))

(add-hook 'mhtml-mode-hook (lambda () (local-set-key (kbd "M-i") 'facemenu-keymap)))

(add-hook 'markdown-mode-hook
	  (lambda ()
	    (local-set-key (kbd "M-n") 'my/transpose-to-next-line)
	    (local-set-key (kbd "M-p") 'my/transpose-to-prev-line)))

;; multiple-cursors
(global-set-key (kbd "C->") 'mc/mark-next-like-this-word)
(global-set-key (kbd "C-<") 'mc/mark-previous-like-this-word)
(global-set-key (kbd "C-S-c C-S-c") 'mc/edit-lines)
(global-set-key (kbd "C-\\") 'mc/skip-to-next-like-this)
(global-set-key (kbd "C-|") 'mc/skip-to-previous-like-this)
