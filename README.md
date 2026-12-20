# k-num-format

K0176 · 精确数字格式化 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

精确缩放十进制格式化器，支持 0..9 位小数缩放、前导零补齐与千分位逗号分隔，拒绝越界精度。

## 架构与安装

根门面 [`num_format.k`](num_format.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import num_format;`：

```sh
k add kense-labs/k-num-format --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](num_format.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：精度 -1..10（边界采样）、正/零/负值与千分位开关组合，核对精确字符输出与非法精度拒绝。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
