# cpp23lab

系统学习 C++23（包含它的基础 C++20）的笔记和示例。重点是理解特性、会选型、知道边界，不追求手写速度。

## 开始

需要 GCC 14 或以上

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

