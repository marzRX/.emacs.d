;; プログラミング言語別のモードやインデントなどの設定。
;; 本ファイルを使用する前に、bash clone_all.sh を実行し、
;; lisp/ 以下に glsl-mode などのモードを用意してください。

;;----------------------------------------------------------------------
;; load-path の設定

;; clone_all.sh で取得した各メジャーモードのディレクトリを
;; load-path に追加する。
(let ((base (expand-file-name "lisp" user-emacs-directory)))
  (dolist (repo '("glsl-mode" "csharp-mode" "kotlin-mode"))
    (let ((dir (expand-file-name repo base)))
      (when (file-directory-p dir)
        (add-to-list 'load-path dir)))))

;; php-mode のリポジトリでは、.el ファイルは、さらに lisp/ の下にある
(let ((dir (expand-file-name "lisp/php-mode/lisp" user-emacs-directory)))
  (when (file-directory-p dir)
    (add-to-list 'load-path dir)))

;;----------------------------------------------------------------------
;; C# mode

;; Emacs 28以前は lisp/ に取得した csharp-mode を読み込む
;; Emacs 29以降は標準搭載のcsharp-modeを使用
(when (< emacs-major-version 29)
  (require 'csharp-mode))

(defun my-csharp-mode-hook ()
  (turn-on-font-lock)
  (turn-on-auto-revert-mode) ;; Visual Studioなどでの外部編集を自動反映
  (setq indent-tabs-mode nil))

(add-hook 'csharp-mode-hook 'my-csharp-mode-hook)

;;----------------------------------------------------------------------
;; C/C++ mode
;; https://emacs.stackexchange.com/questions/41491/indentation-of-multi-line-arrays-within-braces
(defun my-c-mode-hook ()
  (setq indent-tabs-mode nil) ;; 字下げにタブ文字を使わない
  (c-set-offset 'brace-list-intro '+) ;; 配列で深くなりすぎるのを回避
  (turn-on-auto-revert-mode) ;; Visual Studioなどでの外部編集を自動反映
  )
(add-hook 'c-mode-hook 'my-c-mode-hook)
(add-hook 'c++-mode-hook 'my-c-mode-hook)

;;----------------------------------------------------------------------
;; GLSL mode
(require 'glsl-mode)
;; 標準の gnu スタイルは、if などの { を半分ずらして字下げする。
;; stroustrup スタイルにすると、{ が揃い、字下げは 4 桁になる。
;; 元に戻すには、次の add-hook をコメントアウトする（標準の gnu スタイルになる）。
(add-hook 'glsl-mode-hook
          (lambda ()
            (c-set-style "stroustrup")
            (setq c-basic-offset 2          ;; 字下げは 2 桁
                  indent-tabs-mode nil)))

;;----------------------------------------------------------------------
;; Kotlin mode
(require 'kotlin-mode)
(setq kotlin-tab-width 2)
(add-hook 'kotlin-mode-hook
          (lambda () (setq indent-tabs-mode nil))) ;; 字下げにタブ文字を使わない

;;----------------------------------------------------------------------
;; Python mode
(add-hook 'python-mode-hook #'(lambda () 
				(setq python-indent 2)))

;;----------------------------------------------------------------------
;; PHP mode
(require 'php-mode)
;; インデントは 4 桁、タブ文字は使わない
(add-hook 'php-mode-hook
          (lambda ()
            (setq c-basic-offset 4
                  indent-tabs-mode nil)
            ;; switch の中の case を字下げする
            (c-set-offset 'case-label '+)))

;;----------------------------------------------------------------------
;; Rust mode
;; M-x package-install rust-mode
;(require 'rust-mode)

