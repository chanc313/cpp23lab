#!/usr/bin/env bash
# 编译并运行一个示例：./run.sh examples/00-setup/check.cpp
set -euo pipefail

if [ $# -lt 1 ]; then
    echo "用法：./run.sh <文件.cpp> [程序参数...]" >&2
    exit 2
fi

# macOS 自带的 g++ 其实是 Apple Clang，所以只找带版本号的 GCC。
# 想用别的编译器：CXX=clang++ ./run.sh ...
if [ -z "${CXX:-}" ]; then
    for c in g++-16 g++-15 g++-14; do
        if command -v "$c" >/dev/null 2>&1; then CXX=$c; break; fi
    done
fi
if [ -z "${CXX:-}" ]; then
    echo "没有找到 GCC 14 或以上。Ubuntu：sudo apt install g++-14；macOS：brew install gcc" >&2
    exit 1
fi

src=$1
shift
out="build/$(dirname "$src")/$(basename "$src" .cpp)"
mkdir -p "$(dirname "$out")"
"$CXX" -std=c++23 -Wall -Wextra -g -pthread "$src" -o "$out"
exec "./$out" "$@"
