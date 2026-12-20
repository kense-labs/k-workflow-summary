# 有限域契约验证

- 实现提交 `d45cf57ac34fa22e89bcf166e3c1fe35936790d5`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为CI 作业摘要 Markdown 渲染器，统计通过/失败/跳过作业并推导总体结论（PASS/FAIL），强制摘要大小预算上限。
- [独立判据及枚举](model.k) 生成 27 个观察值，期望为真的有 9 个，为假的有 18 个。
- 输入边界为通过/失败/跳过作业计数与字节上限共 32 组摘要渲染验证。
- 契约文件 SHA-256 为 `e5790c1d0d7689a855c28d29b9e53187da8e7f736a339fb5e653582201600795`。

## 结果

```text
states: 53 generated, 27 distinct, 0 left on queue, depth 2
actions (times enabled): Done=26 Evaluate=26
VERDICT: PASS
states: 55 generated, 28 distinct, 0 left on queue, depth 2
actions (times enabled): Done=27 Evaluate=27
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    let all_green = failed == 0;` 改为 `    let all_green = failed <= 1;` 后，第 5 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
