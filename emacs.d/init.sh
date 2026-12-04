#!/usr/bin/env bash
# 把本目录下的 emacs 配置软链到 ~/.emacs.d

SOURCE_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]:-$0}")" && pwd)
TARGET_DIR="$HOME/.emacs.d"

mkdir -p -- "$TARGET_DIR" "$TARGET_DIR/config"

link() {
	local name=$1
	local src="$SOURCE_DIR/$name"
	local dst="$TARGET_DIR/$name"

	if [[ ! -e $src ]]; then
		printf 'skip: %s 不存在\n' "$src" >&2
		return 1
	fi

	ln -sfn -- "$src" "$dst"
	printf '%s -> %s\n' "$dst" "$src"
}

link init.el
link config/config.el
link config/emacs.el
link config/custom.el
link config/compilation.el
