#!/bin/bash

# glsl-mode などのモードを、lisp/ 以下へ取得するスクリプトです。
# programming.el を使う前に、一度だけ実行してください。
#
# モードの取得にはネットワークアクセスが必要です。これを .el の中で行うと
# Emacs の起動が遅くなるため、取得は本スクリプトにまとめています。
#
# 実行: bash clone_all.sh
# すでにクローン先ディレクトリが存在する場合は、スキップします。
# C/C++ (cc-mode) と Python (python-mode) は、Emacs 標準のモードを利用します。
# リポジトリ行の3つ目にタグを書くと、そのタグの版を取得します（省略すると最新）。

set -e

# 実行ディレクトリに依存せず、このスクリプトの置き場所を基準にする。
script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

if ! command -v git >/dev/null 2>&1; then
    echo "Error: git is not installed." >&2
    exit 1
fi

mkdir -p "$script_dir/lisp"

# リポジトリURLとディレクトリ名を配列に定義
repositories=(
    "https://github.com/jimhourihan/glsl-mode.git lisp/glsl-mode"
    "https://github.com/emacs-csharp/csharp-mode.git lisp/csharp-mode"
    "https://github.com/Emacs-Kotlin-Mode-Maintainers/kotlin-mode.git lisp/kotlin-mode"
    # php-mode は Emacs 27 でも使える v1.28.0 を取得する（最新版は Emacs 28.1 以上が必要）。
    "https://github.com/emacs-php/php-mode.git lisp/php-mode v1.28.0"
)

# 配列内の各要素についてリポジトリをクローン
for repo in "${repositories[@]}"; do
    read -r url directory ref <<< "$repo"
    destination="$script_dir/$directory"

    # すでに存在するならスキップ（既存ファイルを上書きしない）
    if [ -e "$destination" ]; then
        echo "Skip: $directory already exists."
        continue
    fi

    echo "Cloning $url into $directory..."
    if [ -n "$ref" ]; then
        # タグを指定して取得する（履歴は不要なので浅くクローンする）
        clone_cmd=(git -c advice.detachedHead=false clone --depth 1 --branch "$ref" "$url" "$destination")
    else
        clone_cmd=(git clone "$url" "$destination")
    fi
    if ! "${clone_cmd[@]}"; then
        echo "Error cloning $url" >&2
        exit 1
    fi
done

echo "All repositories processed."
