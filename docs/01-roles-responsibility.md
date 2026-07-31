# 角色职责与责任边界 / Roles & Responsibility Boundaries

## English

### Why this matters

The single biggest blocker to "product drives AI to open PRs" is **responsibility**:
> Who owns the risk when an AI-generated PR fails in production?

Git records only the committer. It does not distinguish "business owner" from "technical owner." AI-generated code means the committer (product) cannot and should not own technical risk.

### The rule this workflow enforces

> Submitting an AI-assisted PR ≠ the code is deployable.
> When a developer reviews it **and merges it**, the developer *takes over technical responsibility* (exceptions, idempotency, transactions, performance, security, dependencies, standards). The submitter remains responsible for **business correctness** (rules, cases, expected output).

This is made explicit in `templates/PR_TEMPLATE.md` (§0) as a **mandatory liability statement**, and reinforced by CODEOWNERS + protected branches.

### Role shifts

| Role | Old | New |
|---|---|---|
| Business/Product | Write PRD documents | Produce **runnable business-logic prototype + business cases** (AI is the typewriter) |
| Developer | Translate requirements from scratch | Architect, review, harden quality/perf/security, do second-pass optimization |

### The capability bar for business people

Business people do **not** need to write complex algorithms. They **do** need to:
- Read the execution logic of code in their own domain.
- Verify whether AI distorted the business rules.
- Run business cases before submitting.

If a business person cannot read code at all, the AI PR they submit is an unverified draft that costs the team more to review than to rewrite.

---

## 中文

### 为什么这点最重要

"产品驱动 AI 提 PR" 最大的落地阻力是**责任归属**：
> AI 生成的 PR 上线出故障，算谁的？

Git 只记录提交人，不区分"业务责任人"和"技术责任人"。而 AI 生成的代码意味着提交人（产品）没法也不该对技术风险负责。

### 本流程强制的规则

> 提交 AI 辅助生成的 PR ≠ 该代码可以直接上线。
> 开发 Review 通过并合并，即代表开发**接管技术责任**（异常、幂等、事务、性能、安全、依赖、规范）；业务正确性（规则、用例、期望输出）由提交方负责。

这一点写死在 `templates/PR_TEMPLATE.md`（第 0 节）的**强制责任声明**里，并由 CODEOWNERS + 保护分支双重落实。

### 角色偏移

| 角色 | 旧 | 新 |
|---|---|---|
| 业务/产品 | 写 PRD 文档 | 产出**可运行的业务逻辑原型 + 业务用例**（AI 是打字机） |
| 开发 | 从零翻译需求 | 架构、评审、质量/性能/安全加固、二次优化 |

### 业务人员的能力门槛

业务侧**不需要**会写复杂算法，但**必须**：
- 能读懂自己业务领域内代码的执行逻辑。
- 能识别 AI 是否曲解了业务规则。
- 提交前跑通自己的业务用例。

如果业务侧完全读不懂代码，提交出来的就是未经验证的 AI 草稿，团队评审成本反而高于开发自己重写。
