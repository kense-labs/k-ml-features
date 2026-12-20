# 有限域契约验证

- 实现提交 `ae1a9f9592633d55322e64436d30fc996a185f19`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为防数据泄漏的二维多项式特征展开流水线，仅使用训练集范围裁剪并生成 [x0, x1, x0^2, x0*x1, x1^2]。
- [独立判据及枚举](model.k) 生成 10 个观察值，期望为真的有 3 个，为假的有 7 个。
- 输入边界为训练样本前缀长度、输入裁剪边界与特征值组合共 24 组状态。
- 契约文件 SHA-256 为 `001da46ce1348d8a7754eafc7fc2f4962d2bf120b34311191057e96038d61c73`。

## 结果

```text
states: 19 generated, 10 distinct, 0 left on queue, depth 2
actions (times enabled): Done=9 Evaluate=9
VERDICT: PASS
states: 21 generated, 11 distinct, 0 left on queue, depth 2
actions (times enabled): Done=10 Evaluate=10
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if train_n < 1 || train_n > n || clip <= 0.0 {` 改为 `    if train_n < 1 || train_n >= n || clip <= 0.0 {` 后，第 7 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
