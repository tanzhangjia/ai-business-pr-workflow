# AI Business PR Workflow

[English](#english) | [中文](#chinese)

---

## English

**Turn business requirements into runnable code — products drive AI to open PRs, developers review & harden.**

This repository packages a complete, copy-paste workflow for the cross-role code collaboration model:

> Business/Product (business view) → AI generates business-logic code → open a PR → Developer reviews, adds architecture, fixes edge cases & performance & security → merged into main.

### The core idea

Instead of translating natural-language requirements into code (high ambiguity, high communication cost), the **requirement itself becomes a runnable business-logic prototype**. Business people own the business rules; AI is their typewriter; developers shift from translating requirements to architecting, reviewing, and hardening quality.

### What this repo gives you

| Path | What it is |
|---|---|
| `templates/PR_TEMPLATE.md` | Drop-in GitHub/GitLab PR template with the mandatory liability statement |
| `templates/business-self-check.md` | Business-side pre-submit self-check checklist |
| `templates/dev-review-checklist.md` | Developer-side review checklist (exceptions, idempotency, transactions, perf, security, coding standards) |
| `workflow/branch-protection/` | One-click script to enable protected branches via GitHub REST API |
| `workflow/github-actions/` | CI workflow + auto label for AI-generated PRs |
| `workflow/CODEOWNERS.example` | Enforce responsibility boundaries by path |
| `examples/` | A complete, realistic sample PR you can copy |

### The three hard contradictions this solves

1. **Responsibility boundary** — Who owns the risk if an AI-generate PR fails in prod? Solved by a mandatory liability statement in the PR template + branch protection.
2. **Business capability bar** — Business people must *read* code in their domain, not write complex algorithms.
3. **Review cost** — Business must self-run business cases before submitting, so devs review quality, not rewrite from scratch.

### Quick start

1. Copy `templates/PR_TEMPLATE.md` → your repo's `.github/PULL_REQUEST_TEMPLATE.md`
2. Copy `templates/business-self-check.md` and `templates/dev-review-checklist.md` into your docs.
3. Enable protected branches (see `workflow/branch-protection/README.md`).
4. Read `docs/` to understand boundaries and responsibilities.

### When does this fit?

- ✅ Business rule validation, state transitions, calculations, report logic, config parsing, simple internal tool endpoints, workflow condition branches.
- ❌ Low-level framework changes, storage design, complex SQL, concurrency, middleware interaction, distributed transactions, high-throughput endpoints — these stay with the developers.

### License

[MIT](LICENSE) · [![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE) · Copyright (c) 2026 [tanzhangjia](https://github.com/tanzhangjia)

---

## Chinese

**让业务需求变成可运行的代码——产品驱动AI提PR，开发负责评审与加固。**

本仓库把下面这套跨角色代码协同流程沉淀成了开箱即用的完整工具包：

> 产品/业务（业务视角）→ AI 生成业务逻辑代码 → 提交 PR → 开发评审、补架构、修边界与性能、加固安全 → 合并入库。

### 核心思想

不再把自然语言需求翻译成代码（歧义高、沟通成本高），而是让**需求本身就是可运行的业务逻辑原型**。业务侧掌握业务规则，AI 是他们的打字机；开发的工作重心从"翻译需求"上移到"架构、评审、质量加固"。

### 仓库内容

| 路径 | 说明 |
|---|---|
| `templates/PR_TEMPLATE.md` | 可直接拖入仓库的 PR 模板，含强制责任声明 |
| `templates/business-self-check.md` | 业务侧提交前自查清单 |
| `templates/dev-review-checklist.md` | 开发侧评审清单（异常/幂等/事务/性能/安全/编码规范） |
| `workflow/branch-protection/` | 一键启用保护分支的 GitHub REST API 脚本 |
| `workflow/github-actions/` | CI workflow + AI 生成 PR 自动打标 |
| `workflow/CODEOWNERS.example` | 按路径落实责任边界 |
| `examples/` | 一个完整、可照抄的真实范例 PR |

### 解决的三对硬矛盾

1. **责任边界** —— AI 生成的 PR 上线出故障算谁的？通过 PR 模板里的强制责任声明 + 保护分支解决。
2. **业务能力门槛** —— 业务侧不必会写算法，但必须能读懂自己领域内代码在干什么，能识别 AI 是否曲解了业务规则。
3. **评审成本** —— 业务必须先跑通自己的业务用例再提 PR，让开发评审质量而非从零重写。

### 快速上手

1. 把 `templates/PR_TEMPLATE.md` 复制到仓库的 `.github/PULL_REQUEST_TEMPLATE.md`
2. 把两块 checklist 放进团队文档
3. 启用保护分支（见 `workflow/branch-protection/README.md`）
4. 读 `docs/` 理解边界与职责

### 适用边界

- ✅ 业务规则校验、状态流转、简单计算、报表逻辑、配置解析、简单内部工具接口、工作流条件分支。
- ❌ 底层框架改造、存储设计、复杂 SQL、并发逻辑、中间件交互、分布式事务、高吞吐接口——这部分仍是开发的地盘。

### License

[MIT](LICENSE) · [![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE) · Copyright (c) 2026 [tanzhangjia](https://github.com/tanzhangjia)
