# k-ml-features

K1682 · 特征流水线 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

防数据泄漏的二维多项式特征展开流水线，仅使用训练集范围裁剪并生成 [x0, x1, x0^2, x0*x1, x1^2]。

## 架构与安装

根门面 [`ml_features.k`](ml_features.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import ml_features;`：

```sh
k add kense-labs/k-ml-features --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](ml_features.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：训练样本前缀长度、输入裁剪边界与特征值组合共 24 组状态。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
