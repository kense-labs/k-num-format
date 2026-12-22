# 有限域契约验证

- 实现提交 `46368584f06a4be9f98f95c0a5922eb58e87a800`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为精确缩放十进制格式化器，支持 0..9 位小数缩放、前导零补齐与千分位逗号分隔，拒绝越界精度。
- [独立判据及枚举](model.k) 生成 22 个观察值，期望为真的有 16 个，为假的有 6 个。
- 输入边界为精度 -1..10（边界采样）、正/零/负值与千分位开关组合，核对精确字符输出与非法精度拒绝。
- 契约文件 SHA-256 为 `e028d3f0ad6d943a45a0fabde9472f3162d1b22cfff6b94cffa7e307368d7a0c`。

## 结果

```text
states: 43 generated, 22 distinct, 0 left on queue, depth 2
actions (times enabled): Done=21 Evaluate=21
VERDICT: PASS
states: 45 generated, 23 distinct, 0 left on queue, depth 2
actions (times enabled): Done=22 Evaluate=22
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `inline fn format_number(value: i64, scale: i64, group_thousands: bool, out: u8[>..]&) -> i64 {
    if scale < 0 || scale > 9 {` 改为 `inline fn format_number(value: i64, scale: i64, group_thousands: bool, out: u8[>..]&) -> i64 {
    if scale < 1 || scale > 9 {` 后，第 3 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
