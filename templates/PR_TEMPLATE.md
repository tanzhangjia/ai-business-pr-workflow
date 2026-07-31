<!--
  AI Business PR Workflow — 标准 PR 模板
  AI Business PR Workflow — Standard PR Template
  Replace all [bracketed] placeholders.
-->
# PR — [简短标题] / [Short Title]

## 0. 责任声明 / Liability Statement（必填 / Required）

> **本 PR 由 AI 辅助生成** | **This PR is AI-assisted.**
>
> - **业务责任人 / Business Owner:** @(github username)
> - **技术接管人 / Technical Owner (reviewer):** @(github username)
>
> 开发 Review 通过并合并，即代表技术接管人接管技术责任（异常、幂等、事务、性能、安全、依赖、规范）；业务正确性（业务逻辑、业务用例、输出结果是否符合预期）由业务责任人负责。
>
> By merging, the technical owner takes responsibility for technical risk; the business owner remains responsible for business correctness.

---

## 1. 业务背景 / Business Context

<!-- 这段业务规则存在的目的，解决了什么问题。Whom/what this serves and why. -->

## 2. 业务预期输入输出 / Expected I/O

| 输入 / Input | 输出 / Output |
|---|---|
|  |  |

## 3. 业务规则 / Business Rules

- [ ] 规则1 / Rule 1
- [ ] 规则2 / Rule 2
- [ ] 边界场景 / Edge cases considered

## 4. 我之前已验证的用例 / Cases I Already Verified

<!-- 提交前必须跑通。List the business cases you ran before submitting. -->
- [ ] case A: 输入 → 期望 → 实际
- [ ] case B: ...

## 5. 改动文件 / Files Changed

- `path/to/file` — 为什么改 / why

## 6. 业务侧自查 / Business Self-Check

<!-- 见 templates/business-self-check.md，复制勾选结果到这里 -->
- [ ] 已通过业务自查清单 / Business self-check passed

## 7. 开发评审（由技术接管人/Reviewer 填写）/ Dev Review (filled by reviewer)

- [ ] 业务逻辑符合产品意图，无 AI 幻觉曲解需求 / Business logic matches intent, no hallucination
- [ ] 异常处理 / Exception handling
- [ ] 幂等与事务 / Idempotency & transactions
- [ ] 性能 / Performance
- [ ] 安全 / Security
- [ ] 依赖与规范 / Dependencies & coding standards
- [ ] 补充的修复 commit 已在本分支提交 / Hardening commits pushed to this branch

## 8. 测试结果 / Test Results

## 9. 合并判定 / Merge Decision

- [ ] ✅ 通过，可合并 / Approved, mergeable
- [ ] ⛔ 打回给业务侧，需用 AI 迭代 / Returned to business side for AI iteration
