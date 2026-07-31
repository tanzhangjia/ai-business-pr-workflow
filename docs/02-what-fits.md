# 适用边界 / What Fits, What Doesn't

判断一个需求是否适合"业务驱动 AI 提 PR"。决定走这条路前先看这张表。

Use this to decide whether a requirement is suitable for the "business drives AI PR" path.

## English

| ✅ 适合业务驱动 AI 提 PR | ❌ 仍由开发主导 |
|---|---|
| Business rule validation / 业务规则校验 | Low-level framework changes / 底层框架改造 |
| State transitions / 状态流转 | Storage / schema design / 存储与表设计 |
| Simple calculations / 简单计算 | Complex SQL / 复杂 SQL |
| Report logic / 报表逻辑 | Concurrency logic / 并发逻辑 |
| Config parsing / 配置解析 | Middleware interaction / 中间件交互 |
| Simple internal tool endpoints / 简单内部工具接口 | Distributed transactions / 分布式事务 |
| Workflow condition branches / 工作流条件分支 | High-throughput endpoints / 高吞吐接口 |
| Single-responsibility, isolated, few dependencies | Cross-system, heavy side effects, security-sensitive |

### The rule of thumb

Ask: **"Is the risk confined to this function, with a clear input/output and no deep coupling to infrastructure?"**
- If **yes** → business-driven AI PR works (default path).
- If **no** (deep coupling, security, scale, distributed) → developer-led, always.

### Hard requirements to even attempt it

1. Protected branch — product cannot merge directly.
2. Mandatory liability statement in PR template.
3. Business runs self-check before submitting.
4. Developer required-review before merge.

---

## 中文

| ✅ 适合业务驱动 AI 提 PR | ❌ 仍由开发主导 |
|---|---|
| 业务规则校验 | 底层框架改造 |
| 状态流转 | 存储/表结构设计 |
| 简单计算 | 复杂 SQL |
| 报表逻辑 | 并发逻辑 |
| 配置解析 | 中间件交互 |
| 简单内部工具接口 | 分布式事务 |
| 工作流条件分支 | 高吞吐接口 |
| 单一职责、隔离、依赖少 | 跨系统、重副作用、安全敏感 |

### 判断口诀

问一句：**"这个风险是否只局限在这个函数内、有清晰的输入输出、且对基础设施无深层耦合？"**
- ✅ 是 → 适合业务驱动 AI PR（默认路径）。
- ❌ 否（深层耦合、涉及安全、规模、分布式）→ 一律开发主导。

### 想跑这条路的最低门槛

1. 保护分支——产品不能直接合并 main。
2. PR 模板强制责任声明。
3. 业务提交前必跑自查。
4. 合并前必须有开发评审通过。
