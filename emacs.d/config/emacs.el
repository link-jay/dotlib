;; -*- lexical-binding: t; -*-

;; 全局快捷键
(defun dot/run-compile () (interactive)
       (recompile)
       (select-window (get-buffer-window "*compilation*")))

(defun dot/shut-window () (interactive)
       (kill-buffer)
       (when (> (count-windows) 1)
	   (delete-window)))

(defun dot/open-newline () (interactive)
       (beginning-of-line) (open-line 1))

(defun dot/open-nextline () (interactive)
       (end-of-line) (newline))

(defun dot/transpose-to-next-line () (interactive)
       (next-line) (transpose-lines 1) (backward-char))

(defun dot/transpose-to-prev-line () (interactive)
       (next-line) (transpose-lines -1) (backward-char))

(defun dot/repeat-current-line () (interactive)
  (let ((line (buffer-substring-no-properties
               (line-beginning-position) (line-end-position))))
    (end-of-line) (newline) (insert line)))

(defun dot/split-window-above (&optional size) (interactive "P")
       (split-window nil size 'above))

(defun dot/split-window-left (&optional size) (interactive "P")
       (split-window nil size 'left))

(defun dot/tmp-run-command (cmd)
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
(global-set-key (kbd "C-c v") 'dot/repeat-current-line)
(global-set-key (kbd "<f2>") 'compile)
(global-set-key (kbd "<f5>") 'dot/run-compile)
(global-set-key (kbd "S-<f2>") 'dot/tmp-run-command)
(global-set-key (kbd "<f12>") 'gdb)
(global-set-key (kbd "C-<f12>") 'gdb-many-windows)
(global-set-key (kbd "M-g i") (kbd "M-x imenu RET"))
(global-set-key (kbd "C-x b") 'mode-line-other-buffer)
(global-set-key (kbd "C-x C-b") 'switch-to-buffer)
(global-set-key (kbd "C-x k") 'dot/shut-window)
(global-set-key (kbd "C-o") 'dot/open-newline)
(global-set-key (kbd "M-o") 'dot/open-nextline)
(global-set-key (kbd "M-n") 'dot/transpose-to-next-line)
(global-set-key (kbd "M-p") 'dot/transpose-to-prev-line)
(global-set-key (kbd "C-x 2") 'dot/split-window-above)
(global-set-key (kbd "C-x 3") 'dot/split-window-left)

;; 模式快捷键
(defun dot/indent-open-newline () (interactive)
 (indent-for-tab-command)
 (dot/open-newline)
 (indent-for-tab-command))

(defun dot/indent-open-nextline () (interactive)
 (indent-for-tab-command)
 (dot/open-nextline)
 (indent-for-tab-command))

(dolist (mode-hook '(c-mode-hook
		c++-mode-hook
		lua-mode-hook
		mhtml-mode-hook
		graphviz-dot-mode-hook
		zig-mode-hook))
  (add-hook mode-hook
	    (lambda ()
	      (local-set-key (kbd "C-o") 'dot/indent-open-newline)
	      (local-set-key (kbd "M-o") 'dot/indent-open-nextline))
	    ))

(add-hook 'mhtml-mode-hook (lambda () (local-set-key (kbd "M-i") 'facemenu-keymap)))

(add-hook 'markdown-mode-hook
	  (lambda ()
	    (local-set-key (kbd "M-n") 'dot/transpose-to-next-line)
	    (local-set-key (kbd "M-p") 'dot/transpose-to-prev-line))
	  )

;; multiple-cursors
(global-set-key (kbd "C->") 'mc/mark-next-like-this-word)
(global-set-key (kbd "C-<") 'mc/mark-previous-like-this-word)
(global-set-key (kbd "C-S-c C-S-c") 'mc/edit-lines)
(global-set-key (kbd "C-\\") 'mc/skip-to-next-like-this)
(global-set-key (kbd "C-|") 'mc/skip-to-previous-like-this)
