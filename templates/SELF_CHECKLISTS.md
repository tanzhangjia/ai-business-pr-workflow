# 业务侧自查清单 / Business Self-Check Checklist

> 提交 PR 前，业务责任人必须逐项勾选。你的目标是：**确保这段 AI 生成的代码忠实还原了你的业务规则**——而不是把未经验证的 AI 草稿扔给开发评审。
>
> Complete before opening a PR. Your goal: ensure the AI-generated code faithfully reflects **your** business rules — not to hand an unverified AI draft to the reviewer.

## A. 业务规则还原度 / Business Rule Fidelity

- [ ] AI 是否曲解或遗漏了任何业务条件？/ Did AI misinterpret or drop any business condition?
- [ ] **if/else 分支、判断条件**是否与你的业务规则一一对应？/ Do the if/else branches map 1:1 to your rules?
- [ ] 数字计算（金额、比例、折扣、上限/下限）是否与你的口径一致？/ Do numeric calculations match your business formulas?
- [ ] 是否所有**业务常量**（阈值、枚举、配置）正确？/ Are all business constants (thresholds, enums, config) correct?

## B. 边界场景 / Edge Cases

- [ ] 空值 / 空数组 / 空字符串？/ Null / empty array / empty string?
- [ ] 最小值和最大值边界？/ Min & max boundaries?
- [ ] 异常输入（非法格式、超范围、负数）？/ Invalid input (bad format, out of range, negatives)?
- [ ] 重复触发 / 重复提交？/ Duplicate submissions?
- [ ] 状态节点是否全覆盖（含首尾状态）？/ All state transitions covered (incl. start & end states)?

## C. 输出验证 / Output Verification

- [ ] 是否已**实际运行**业务用例验证输出？/ Did you actually run the cases and verify output?
- [ ] 期望值与实际值是否一致？/ Do expected and actual values match?
- [ ] 输出格式（类型、单位、字段名）是否符合业务口径？/ Is output format correct per business (type, unit, field names)?

## D. 可评审性 / Reviewability

- [ ] 代码注释是否表达了**业务意图**（对开发有意义的注释）？/ Do comments express business intent (useful to devs)?
- [ ] 是否已把**业务背景与用例**写进 PR 描述？/ Is business context & test cases in the PR description?
- [ ] 是否标注了"本 PR 由 AI 辅助生成 + 业务责任人 + 技术接管人"？/ Liability statement filled in?

---

# 开发者侧评审清单 / Developer Review Checklist

> 技术接管人（Reviewer）合并前必须逐项确认。你的目标：**在业务方提交的逻辑原型之上，补齐架构与质量，让它可以安全上线。** 不是在 PR 上重写它，而是验证 + 加固。
>
> Before merging, confirm each. Your job: harden the business prototype with architecture & quality so it is safe to ship — validate + harden, not rewrite.

## A. 业务正确性 / Business Correctness

- [ ] 业务逻辑是否符合产品意图？是否 AI 幻觉（编造了不存在的规则/变量）？/ Matches intent? Any hallucinated rules/identifiers?
- [ ] 是否与既有代码/数据模型的约定一致？/ Consistent with existing conventions & data models?

## B. 异常与容错 / Exceptions & Fault Tolerance

- [ ] 异常是否被正确捕获与上抛，而非静默吞掉？/ Exceptions caught/thrown correctly, not swallowed?
- [ ] 是否遗漏了必然发生的失败路径（网络、IO、外部依赖）？/ Failure paths (network, IO, external deps) handled?
- [ ] 是否有空指针/索引越界/类型转换风险？/ Null ptr / index out of range / type cast risks?

## C. 幂等与事务 / Idempotency & Transactions

- [ ] 写操作是否幂等（重复执行不产生副作用）？/ Writes idempotent (no side effects on retry)?
- [ ] 多步操作是否在事务内，失败可回滚？/ Multi-step ops transactional & rollback-safe?
- [ ] 是否存在并发写冲突？/ Concurrent-write conflicts?

## D. 性能 / Performance

- [ ] 算法/循环是否存在 N+1、O(n²)、内存无界增长？/ N+1, O(n²), unbounded memory?
- [ ] 是否滥用了同步/阻塞操作？/ Unnecessary sync/blocking calls?
- [ ] 大数据量下是否仍可接受？/ Acceptable at scale?

## E. 安全 / Security

- [ ] 输入是否经过校验/转义（注入、XSS）？/ Input validated/escaped (injection, XSS)?
- [ ] 是否暴露了敏感数据（密钥、PII、日志泄漏）？/ Sensitive data exposed (keys, PII, log leakage)?
- [ ] 权限/越权检查是否存在？/ Authorization / broken-access-control checked?

## F. 依赖与规范 / Dependencies & Standards

- [ ] 依赖是否正确、最小化、无已知漏洞？/ Deps correct, minimal, no known CVEs?
- [ ] 是否符合团队编码规范 / lint / 格式化？/ Follows team style / lint / formatting?
- [ ] 是否有单元测试覆盖关键分支？/ Key branches unit-tested?

## G. 责任接管 / Responsibility Takeover

- [ ] 已确认本 PR 为 AI 辅助生成，本人作为**技术接管人**确认接管技术责任 / Confirm AI-assisted & you assume technical ownership
- [ ] 必要的修复 commit 已推送到本分支（而不是口头要求改） / Hardening commits pushed to this branch
