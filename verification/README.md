# 有限域契约验证

- 实现提交 `6bcacfda82e2fb634af17c12bea8cb3a40ab93e7`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为双端整数环形队列，容量 256，满和空操作返回失败。
- [独立判据及枚举](model.k) 生成 256 个观察值，期望为真的有 208 个，为假的有 48 个。
- 输入边界为遍历所有 4 步双端操作，与移位数组对照。
- 契约文件 SHA-256 为 `5f2b72ce939f42b3f0df2421f4f32995d0f3e39594f455f9204aa97d1cfcc58d`。

## 结果

```text
states: 511 generated, 256 distinct, 0 left on queue, depth 2
actions (times enabled): Done=255 Evaluate=255
VERDICT: PASS
states: 513 generated, 257 distinct, 0 left on queue, depth 2
actions (times enabled): Done=256 Evaluate=256
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `let h = (q.head + 255) & 255; q.head = h; q.data[h] = x; q.n += 1; return true;` 改为 `let h = (q.head + 254) & 255; q.head = h; q.data[h] = x; q.n += 1; return true;` 后，第 0 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
