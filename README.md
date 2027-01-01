# cpp23lab

系统学习 C++23（包含它的基础 C++20）的笔记和示例。重点是理解特性、会选型、知道边界，不追求手写速度。

## 开始

需要 GCC 14 或以上。

```bash
sudo apt install g++-14 cmake           # Ubuntu 24.04
brew install gcc cmake                  # macOS
./run.sh examples/00-setup/check.cpp    # 看到「C++23 环境可用」即可
```

## 编译示例

`examples/` 下每个 `.cpp` 是一个独立程序，新增文件不用改 `CMakeLists.txt`。

```bash
cmake -B build                 # 首次配置
cmake --build build            # 编译全部
./build/bin/00-setup_check     # 名字由路径得到：00-setup/check.cpp
```

在 VS Code 里打开 `examples/` 下的文件，按 Ctrl+Shift+B（macOS 为 Cmd+Shift+B）即可编译并运行它。

只想快速跑一个文件，用 `./run.sh <文件.cpp>`。

## 目录

| 位置 | 内容 |
| --- | --- |
| [docs/outline.md](docs/outline.md) | 学习大纲，共 11 个模块 |
| [docs/quiz.md](docs/quiz.md) | 摸底题，共 15 题 |
| `examples/` | 每课的可运行示例，按模块编号 |
| `log/` | 每日学习记录，一天一个文件 |

## 进度

| 日期 | 内容 |
| --- | --- |
| 2026-12-31 | 定大纲，出摸底题 |
