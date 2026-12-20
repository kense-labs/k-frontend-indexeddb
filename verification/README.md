# 有限域契约验证

- 实现提交 `04e46e91e0cc0fa0af391f44bcb10c50a0aa62f8`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为IndexedDB 对象仓库事务打开器，按数据库版本号与读写模式验证升级需求并拒绝版本回退。
- [独立判据及枚举](model.k) 生成 24 个观察值，期望为真的有 10 个，为假的有 14 个。
- 输入边界为现有库版本、请求版本与事务读写模式共 48 组对象仓库验证。
- 契约文件 SHA-256 为 `813c0e1a6060df7e4887700c1602623843e0b4001a9817e587f12253b394f704`。

## 结果

```text
states: 47 generated, 24 distinct, 0 left on queue, depth 2
actions (times enabled): Done=23 Evaluate=23
VERDICT: PASS
states: 49 generated, 25 distinct, 0 left on queue, depth 2
actions (times enabled): Done=24 Evaluate=24
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if req_ver < db.version {` 改为 `    if req_ver < 0 {` 后，第 15 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
