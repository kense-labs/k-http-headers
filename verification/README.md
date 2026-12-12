# 有限域契约验证

- 实现提交 `f27fe5b39887ea5eea83eee93f1bbe08e5e8cb38`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为32 项大小写不敏感的单值 HTTP 头集合，拒绝非法字段名与控制字符，不合并多值头。
- [独立判据及枚举](model.k) 生成 128 个观察值，期望为真的有 96 个，为假的有 32 个。
- 输入边界为枚举 ASCII 字节写入头值，失败保留旧值。
- 契约文件 SHA-256 为 `a1ab1dfe5de72b19e8c088a481186e82581e74b2056e743ec217d96ad55e8a64`。

## 结果

```text
states: 255 generated, 128 distinct, 0 left on queue, depth 2
actions (times enabled): Done=127 Evaluate=127
VERDICT: PASS
states: 257 generated, 129 distinct, 0 left on queue, depth 2
actions (times enabled): Done=128 Evaluate=128
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    for c in v { if (c < 32 && c != 9) || c == 127 { return false; } }` 改为 `    for c in v { if (c < 32 && c != 8) || c == 127 { return false; } }` 后，第 8 号观察值出现反例。预期 0，实际 1，后置条件 1。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
