# 有限域契约验证

- 实现提交 `83cf63423829f3add5b1c3a5a8a10190ea48db70`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为布尔搜索表达式解析器，识别必选(+term)、排除(-term)与可选词项，拒绝空查询、裸前缀与纯排除无正向词查询。
- [独立判据及枚举](model.k) 生成 12 个观察值，期望为真的有 6 个，为假的有 6 个。
- 输入边界为14 组含正向、必选、排除、空串、裸 +/- 与纯排除的布尔查询串。
- 契约文件 SHA-256 为 `099281c584852654cb0faf2780c32a5e2af679d21c5fdaa2da737e9a6c1e2b0d`。

## 结果

```text
states: 23 generated, 12 distinct, 0 left on queue, depth 2
actions (times enabled): Done=11 Evaluate=11
VERDICT: PASS
states: 25 generated, 13 distinct, 0 left on queue, depth 2
actions (times enabled): Done=12 Evaluate=12
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if must + should == 0 {` 改为 `    if must + should + must_not == 0 {` 后，第 8 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
