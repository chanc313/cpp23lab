# C++23 学习大纲

## 目标与学习方式

学完后，你能读懂现代 C++23 代码，能判断一个特性该不该用，并能说清它替代了什么、代价是什么。手写速度不作要求。

每个模块按同样的四步走：

1. **旧写法痛在哪**：先看 C++17 及以前怎么做。
2. **C++20/23 怎么解决**：核心概念加最小可运行示例。
3. **边界和陷阱**：什么时候会出错，什么时候不该用。
4. **检验**：读代码、预测输出、找 bug、做选型，而不是默写。

“广度为主”有一个例外：值类别与移动、RAII 与生命周期、模板推导这三块必须扎实。Ranges 的悬垂引用、协程的生命周期错误、Concepts 的约束失败，根源都在这里。跳过它们，后面只会记住语法。

## 学习大纲

目标标准是 C++23。它建立在 C++20 之上：四大核心 Concepts、Ranges、协程和 Modules 都来自 C++20，C++23 主要是补全和改进。所以两者一起学，表中**加粗**的是 C++23 新增内容。

表中顺序就是学习顺序，摸底后会调整模块 0 的内容和各模块的深浅。

| 模块 | 内容 | 深度 | 学完能做到 |
| --- | --- | --- | --- |
| 0 基础补漏 | 值类别与移动、RAII 与生命周期、模板推导与完美转发、lambda | 掌握 | 能说出一段代码何时拷贝、何时移动、何时悬垂 |
| 1 日常小特性 | `std::span`、`std::format`、指定初始化、`using enum`、`std::cmp_less`、`source_location`、**`std::print`**、**`std::mdspan` 与多维下标**、**`flat_map`**、**`to_underlying`** | 会用 | 看到旧写法能想到更安全的替代 |
| 2 错误处理 | **`std::expected`**、**`expected` 与 `optional` 的链式操作**、与异常和错误码对比 | 掌握 | 能为一个接口选对错误处理方式并说明理由 |
| 3 三路比较 | `<=>`、三种比较类别、`==` 的改写规则 | 会用 | 能判断何时 `= default`，何时要自己写 `==` |
| 4 编译期计算 | `constexpr` 的扩展、`consteval`、`constinit`、类类型非类型模板参数、**`if consteval`** | 会用 | 能区分“可以”与“必须”在编译期求值 |
| 5 Concepts 与泛型接口 | `requires`、标准概念、约束重载与包含关系、与 SFINAE 对比、**显式对象参数（deducing this）** | 掌握 | 能为接口设计合理约束，能读懂约束报错 |
| 6 Ranges | 范围算法、投影、视图组合、惰性求值、悬垂与借用范围、**`ranges::to`**、**`zip`、`enumerate`、`chunk`、`slide` 等新视图** | 掌握 | 能写数据处理管线，并指出其中的生命周期风险 |
| 7 并发 | `jthread`、`stop_token`、`latch`、`barrier`、`semaphore`、`atomic::wait`、`atomic_ref`、**`move_only_function`** | 会用 | 能为线程协作问题选对同步原语 |
| 8 协程 | `co_await`、`co_yield`、promise 与 awaiter 的分工、帧的生命周期、**`std::generator`** | 理解机制 | 能画出挂起与恢复的执行顺序，会用 `generator` |
| 9 Modules | `import` 与 `export`、模块分区、与头文件共存、构建系统支持、**`import std`** | 理解机制 | 能判断一个项目现在该不该迁移 |
| 10 综合应用 | 传感器数据处理管线，串起 `span`、`expected`、Concepts、Ranges、`jthread` | 会用 | 能对每处特性选择说明理由 |

### 为什么这样排

- **错误处理提前**：`std::expected` 不依赖其他新特性，后面的示例会反复用到它。
- **Concepts 在 Ranges 之前**：Ranges 的接口和报错都用 Concepts 表达。
- **协程不要求手写框架**：C++23 有了 `std::generator`，可以先用再看原理。但标准库仍没有现成的异步任务类型。
- **Modules 放最后**：语言设计已定，但工具链仍有缺口。[GCC 文档](https://gcc.gnu.org/onlinedocs/gcc/C_002b_002b-Modules.html)写明其支持尚不完整，且要单独加 `-fmodules`。

### 环境与机器人方向的关系

示例统一用 `g++ -std=c++23`，建议 GCC 14 或以上。当前 GCC 的[默认标准是 `gnu++20`](https://gcc.gnu.org/onlinedocs/gcc/Standards.html)，所以 `-std=c++23` 必须显式写出。

| C++23 标准库特性 | 最低 GCC 版本 |
| --- | --- |
| `expected` 及其链式操作、`zip`、`enumerate` | 13 |
| `print`、`ranges::to` | 14 |
| `flat_map`、`import std` | 15 |
| `mdspan` | 16 |

版本取自 [libstdc++ 的 C++23 状态表](https://github.com/gcc-mirror/gcc/blob/master/libstdc++-v3/doc/xml/manual/status_cxx2023.xml)。

⚠️ ROS 2 Lyrical 的[最低语言要求是 C++20](https://github.com/ros2/ros2_documentation/blob/lyrical/source/Releases/lyrical/supported-platforms.rst)，不是 C++23。自己的节点内部可以用 C++23；要给别人用的包，公共头文件应停在 C++20。

