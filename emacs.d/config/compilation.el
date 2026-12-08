;; -*- lexical-binding: t; -*-

;; ANSI 转义序列渲染：gcc -fsanitize=address 等的输出带 SGR 颜色码，
;; 默认 compilation 会把它们原样显示成 ^[[1;31m。这里在"过滤阶段"就地转换。
(require 'ansi-color)

;; 编译缓冲区
(add-hook 'compilation-filter-hook #'ansi-color-compilation-filter)
;; gdb / shell 等 comint 派生缓冲区（gdb 走 GUD，输出也带色）
(add-hook 'comint-output-filter-functions #'ansi-color-process-output)

;; 8 个基础色 → 面。Emacs 28+ 默认值即是此映射，这里显式写出以表达意图，
;; 若日后确认默认一致可整段删除。
(setq ansi-color-faces-vector
      [default
       ansi-color-red          ; 1: red    → ASAN 错误
       ansi-color-green        ; 2: green
       ansi-color-yellow       ; 3: yellow → 警告
       ansi-color-blue         ; 4: blue   → ASAN 栈追踪
       ansi-color-magenta
       ansi-color-cyan
       default])

;; 面配色。使用 face-override-spec：它在 face 重算时最后应用，
;; 优先级高于主题与 custom.el 里的 customized-face，所以换主题 / 重载主题
;; 都不会丢色；同时不会被 Custom 记录、不会污染 custom.el。
;; （ansi-color-bold 与 ansi-color-names-vector 不再设置：
;;   前者 defface 默认就是 :weight bold，后者自 28 起已 obsolete。）
(defconst my/ansi-face-specs
  '((ansi-color-red        (:foreground "#f43841" :weight bold)) ; ASAN 错误
    (ansi-color-green      (:foreground "#73c936"))              ; 成功
    (ansi-color-yellow     (:foreground "#ffdd33"))              ; 警告
    (ansi-color-blue       (:foreground "#96a6c8"))              ; 栈追踪 (niagara)
    (ansi-color-cyan       (:foreground "#95a99f"))              ; quartz 偏青
    (ansi-color-magenta    (:foreground "#9e95c7"))              ; wisteria
    (ansi-color-bright-red (:foreground "#ff4f58" :weight bold))))

(dolist (spec my/ansi-face-specs)
  (face-spec-set (car spec) (list (list t (cadr spec))) 'face-override-spec))
