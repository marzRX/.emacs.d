;; Linux Mint 22.3 で発生する次の問題を解決するため
;; 端末から起動した際、emacs にフォーカスが移らない問題への対応
(defun my/focus-frame (&optional frame)
  (let ((target-frame (or frame (selected-frame))))
    (when (display-graphic-p target-frame)
      (select-frame-set-input-focus target-frame)
      (when (eq system-type 'darwin)
        (ignore-errors
          (do-applescript "tell application \"Emacs\" to activate"))))))
(if (daemonp)
    (add-hook 'after-make-frame-functions #'my/focus-frame)
  (add-hook 'window-setup-hook #'my/focus-frame))

;; 起動時のスタートアップ画面を表示しない
(setq inhibit-startup-screen t)

;; *scratch* バッファの初期メッセージを表示しない
(setq initial-scratch-message nil)

;; C-h を Backspace に変更
;; C-h の標準ヘルプ機能は F1 キーから引き続き利用できる
;; 例: C-a のキーバインドを調べる場合は F1 k C-a
(global-set-key (kbd "C-h") #'backward-delete-char-untabify)

;; End キーで Undo
(global-set-key (kbd "<end>") #'undo-only)

;; Shift + End キーで Redo（Emacs 28以降）
(when (fboundp 'undo-redo)
  (global-set-key (kbd "S-<end>") #'undo-redo))

;; ツールバーを表示しない
(tool-bar-mode -1)

;; 外部エディタで保存したら自動反映
(global-auto-revert-mode 1)

;; Linux で漢字を日本語フォントで表示する
(when (and (eq system-type 'gnu/linux)
           (find-font (font-spec :family "Noto Sans CJK JP")))
  (set-fontset-font t 'han "Noto Sans CJK JP"))

;; フォントサイズを11ptへ(デフォルトは10pt)
(set-face-attribute 'default nil :height 110)

;; ビープ音を鳴らさない
(setq ring-bell-function 'ignore)

;; 対応する括弧を強調
(show-paren-mode 1)

;; マウスホイールのスクロール調整
(setq mouse-wheel-scroll-amount '(1 ((shift) . 5) ((control)))
      mouse-wheel-progressive-speed nil)

;; オプション設定を有効にする場合はコメントを外してください
;; (load-file (expand-file-name "optional-settings.el" (file-name-directory load-file-name)))

;; プログラミング用の設定（事前に bash clone_all.sh を実行しておくこと）
;; (load-file (expand-file-name "programming.el" (file-name-directory load-file-name)))
