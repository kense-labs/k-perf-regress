# k-perf-regress

K1192 · 回归显著性比较 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

性能回归显著性比较器，强制基线与候选样本数均不低于 3，计算均值变化千分比并按容忍阈值判定回归。

## 架构与安装

根门面 [`perf_regress.k`](perf_regress.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import perf_regress;`：

```sh
k add kense-labs/k-perf-regress --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](perf_regress.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：样本数不足与基线/候选均值变化跨回归阈值共 32 组比较验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
