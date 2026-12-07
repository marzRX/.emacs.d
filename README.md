# .emacs.d

Linux Mint 22 への Emacs インストール動画と連動した設定ファイルです。


Emacs を使い始めるときに、あると便利な設定を、できるだけ少ない構成でまとめています。

## ファイル概要

- `init.el`: メインの設定ファイル
- `optional-settings.el`: あると便利な追加の設定集（`init.el` のコメントを外すと有効）
- `programming.el`: C/C++、C#、Kotlin、GLSL、PHP、Python のモードとインデントの設定（`clone_all.sh` を実行して、`init.el` のコメントを外すと有効）
- `clone_all.sh`: `programming.el` が使うモードを `lisp/` 以下へ取得するスクリプト（`programming.el` を使う前に、`bash clone_all.sh` を一度だけ実行）

## 対応環境

次の環境で、共通して動くことを目標にしています。

- Linux Mint 22 / 21
- Rocky Linux 9.5 〜 9.9
- Windows 10

更新のたびに、すべての環境で確認しているわけではありません。
動かない環境がありましたら、お知らせください。
