// 环境自检：能编译并输出 "C++23 环境可用" 就说明编译器够用。
#include <expected>
#include <generator>
#include <print>
#include <ranges>
#include <string>
#include <vector>

std::expected<int, std::string> half(int n) {
    if (n % 2 != 0) return std::unexpected("奇数");
    return n / 2;
}

std::generator<int> count_to(int n) {
    for (int i = 1; i <= n; ++i) co_yield i;
}

int main() {
    auto squares = count_to(3)
                 | std::views::transform([](int x) { return x * x; })
                 | std::ranges::to<std::vector>();
    if (squares != std::vector{1, 4, 9} || half(4) != 2 || half(3).has_value()) {
        std::println("自检失败");
        return 1;
    }
    std::println("C++23 环境可用（GCC {}.{}）", __GNUC__, __GNUC_MINOR__);
}
