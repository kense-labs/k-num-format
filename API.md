# 精确数字格式化接口草案

建议导入名为 `num_format`。以下为讨论用伪签名，未承诺 K ABI。

```text
format_number(value: i64, scale: i64, group_thousands: bool, out: u8[>..]&) -> i64
format_with_config(value: i64, cfg: FormatConfig, out: u8[>..]&) -> i64
format_signed(value: i64, scale: i64, group_thousands: bool, out: u8[>..]&) -> i64
format_padded(value: i64, min_width: i64, pad_char: u8, out: u8[>..]&) -> i64
format_currency(value: i64, scale: i64, symbol: const u8[:], out: u8[>..]&) -> i64
format_diagnostic(rc: i64) -> const u8[:]
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 带精度的数值，首个夹具使用「为精确数字格式化构造最小有效带精度的数值，调用 format_number。对照组覆盖零、最小正数和边界值」 |
| 成功 | 返回数值与精度信息，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。溢出或精度不足时显式报告 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
