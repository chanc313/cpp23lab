# 摸底题

共 15 题，只读代码，不用写，也不要查资料或运行。不确定就答“不会”，猜对反而会让大纲跳过你需要的内容。能顺手写半句理由最好，它比选项更能说明问题。

示例都省略了头文件和 `using namespace std;`，按 `g++ -std=c++23` 编译。

## 基础部分

**第 1 题** 输出什么？

```cpp
struct Buf {
  Buf() = default;
  Buf(const Buf&)     { cout << "copy "; }
  Buf(Buf&&) noexcept { cout << "move "; }
};
const Buf a;
Buf b = std::move(a);
Buf c = std::move(b);
```

A. move move　B. copy move　C. copy copy　D. 编译失败

**第 2 题** `reserve` 触发扩容，输出什么？

```cpp
struct Buf {
  Buf() = default;
  Buf(const Buf&) { cout << "copy "; }
  Buf(Buf&&)      { cout << "move "; }   // 注意：没有 noexcept
};
vector<Buf> v(1);
v.reserve(100);
```

A. move　B. copy　C. 什么都不输出　D. 先 copy 再 move

**第 3 题** 这段代码有什么问题？怎么改最好？

```cpp
class Image {
  int* data_;
public:
  explicit Image(int n) : data_(new int[n]) {}
  ~Image() { delete[] data_; }
};
Image a(100);
Image b = a;
```

**第 4 题** 输出什么？

```cpp
void g(int&)  { cout << "L "; }
void g(int&&) { cout << "R "; }
template <class T>
void f(T&& x) { g(x); g(std::forward<T>(x)); }

int n = 0;
f(n);
f(1);
```

A. L L R R　B. L L L R　C. L R L R　D. L L L L

**第 5 题** `make()()` 的结果是什么？

```cpp
function<int()> make() {
  int n = 42;
  return [&] { return n; };
}
```

A. 一定是 42　B. 一定是 0　C. 未定义行为　D. 编译失败

**第 6 题** 运行时会发生什么？

```cpp
int main() {
  { thread t([] { cout << "work\n"; }); }
  cout << "done\n";
}
```

A. 正常输出 work 和 done　B. 线程被自动分离　C. 程序调用 `terminate` 终止　D. 编译失败

## C++20 部分

**第 7 题** 输出什么？

```cpp
template <class T>                void f(T) { cout << "A "; }
template <std::integral T>        void f(T) { cout << "B "; }
template <std::signed_integral T> void f(T) { cout << "C "; }

f(1); f(1u); f(1.0);
```

A. C B A　B. B B A　C. A A A　D. 重载有歧义，编译失败

**第 8 题** 输出什么？

```cpp
vector<int> v{1, 2, 3};
auto r = v | views::transform([](int x) { cout << "t" << x << " "; return x * 10; });
cout << "start ";
v[0] = 7;
for (int x : r | views::take(2)) cout << x << " ";
```

A. t1 t2 t3 start 10 20　B. start t7 t2 t3 70 20　C. start t7 70 t2 20　D. start t1 10 t2 20

**第 9 题** `a < b` 和 `a == b` 各自能编译吗？

```cpp
struct Version {
  int major, minor;
  auto operator<=>(const Version& o) const {
    if (auto c = major <=> o.major; c != 0) return c;
    return minor <=> o.minor;
  }
};
```

A. 都能　B. 只有 `<` 能　C. 只有 `==` 能　D. 都不能

**第 10 题** 哪一行编译失败？

```cpp
constexpr int f(int n) { return n * n; }
consteval int g(int n) { return n * n; }

int n = 3;
int a = f(n);   // 第 1 行
int b = g(3);   // 第 2 行
int c = g(n);   // 第 3 行
```

A. 第 1 行　B. 第 3 行　C. 第 1 行和第 3 行　D. 都能编译

**第 11 题** `Gen` 是一个惰性生成器：创建后先挂起，每次 `next()` 恢复执行并返回产出的值。输出什么？

```cpp
Gen counter() {
  cout << "A ";
  co_yield 1;
  cout << "B ";
  co_yield 2;
}

auto g = counter();
cout << "M ";
cout << g.next() << " ";
```

A. A M 1　B. M A 1　C. M A 1 B　D. A B M 1

**第 12 题** 函数只读一段连续的 `double`，调用方可能传 `vector`、`array` 或 C 数组。参数类型选哪个？为什么？

A. `const vector<double>&`　B. `const double*` 加长度　C. `span<const double>`　D. `vector<double>`

## C++23 部分

没接触过很正常，直接答“不会”即可。

**第 13 题** 输出什么？

```cpp
expected<int, string> parse(string_view s) {
  cout << "P ";
  if (s.empty()) return unexpected("empty");
  return (int)s.size();
}
expected<int, string> check(int n) {
  cout << "C ";
  if (n > 3) return unexpected("too long");
  return n;
}

auto r = parse("").and_then(check)
                  .transform([](int n) { cout << "T "; return n * 2; });
cout << (r ? to_string(*r) : r.error());
```

A. P C T 0　B. P C empty　C. P empty　D. 抛出异常

**第 14 题** 输出什么？

```cpp
struct Base {
  void hello(this auto&& self) { self.name(); }
  void name() { cout << "Base "; }
};
struct Derived : Base {
  void name() { cout << "Derived "; }
};

Derived d;
d.hello();
Base& b = d;
b.hello();
```

A. Base Base　B. Derived Derived　C. Derived Base　D. 编译失败

**第 15 题** 输出什么？

```cpp
vector<int> id{1, 2, 3};
vector<double> hz{10, 20};
for (auto [i, h] : views::zip(id, hz)) {
  h += i;
  cout << i << " ";
}
cout << hz[0];
```

A. 1 2 10　B. 1 2 11　C. 1 2 3 11　D. 长度不同，未定义行为

## 怎么交卷

在对话里回一行即可，例如：`1X 2不会 3（写问题和改法） 4X …`。另外请补一句：你实际用过下面哪些？Concepts、Ranges、`<=>`、`span`、`format`、`jthread`、协程、Modules、expected、print。
