# 有限域契约验证

- 实现提交 `cb56aa89cd51130e51131dd7aaccede41cc6ab75`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为Andrew 单调链二维凸包算法，精确整数叉积剔除内点与凹点，计算凸包顶点数与两倍面积，拒绝共线或不足三点退化输入。
- [独立判据及枚举](model.k) 生成 16 个观察值，期望为真的有 15 个，为假的有 1 个。
- 输入边界为三角形、含内点正方形、共线点集与不足三点共 16 组凸包验证。
- 契约文件 SHA-256 为 `b1dd7cef0c359fd40d585d47a9d65b4ca1ad4c0efa65d77e1cdd8ff5449c1de0`。

## 结果

```text
states: 31 generated, 16 distinct, 0 left on queue, depth 2
actions (times enabled): Done=15 Evaluate=15
VERDICT: PASS
states: 33 generated, 17 distinct, 0 left on queue, depth 2
actions (times enabled): Done=16 Evaluate=16
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if area2 == 0 {` 改为 `    if area2 < 0 {` 后，第 0 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
