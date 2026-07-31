# 范例 PR / Example PR — 阶梯折扣计算

这是一个完整、可照抄的范例：业务侧用 AI 生成一段"阶梯折扣"业务逻辑，本地跑通用例后按模板提 PR；开发评审后补了 3 个修复 commit。**把这份文件当作"照着填"的样板，而不是文档。**

This is a complete, copy-paste example: a business person uses AI to write a "tiered discount" business rule, runs the cases locally, and opens a PR per the template; the developer reviews and adds 3 hardening commits. **Treat this as a fill-in-the-blank sample, not prose.**

---

## 代码片段 / Code snippet (`billing/discount.py` — 业务侧 AI 初稿)

```python
def calc_discount(amount, vip_level):
    """阶梯折扣：满减 + 会员折扣。"""
    discount = 0

    # 满 1000 减 100
    if amount >= 1000:
        discount += 100
    # 满 500 减 30
    elif amount >= 500:
        discount += 30

    # 会员额外 9 折（对满减后的金额）
    if vip_level >= 2:
        discount += (amount - discount) * 0.1

    return discount
```

---

## PR 描述 / PR Description（按模板填写 / per template）

### §0 责任声明 / Liability

> **本 PR 由 AI 辅助生成** · **AI-assisted.**
> - 业务责任人 / Business Owner: @alice-product
> - 技术接管人 / Technical Owner: @bob-backend

### §1 业务背景 / Context

促销活动：订单金额满减，等级 ≥2 的会员在满减基础上再额外 9 折。原逻辑在多个接口重复，抽成公共函数。

### §2 输入输出 / I/O

| 输入 | 输出 |
|---|---|
| amount=600, vip=2 | 满减 30 + 9折(570*0.1=57) = 87 |
| amount=1000, vip=0 | 100 |
| amount=300, vip=2 | 9折 30 |

### §3 业务规则 / Rules

- 满 1000 减 100；满 500 减 30（不叠加，取更高档）✅
- 会员折扣基于**满减后**金额 ✅
- 折扣单独返回，总价 = amount - discount，由调用方算 ✅

### §4 已验证用例 / Verified cases

- [x] (600, 2) → 期望 87，实际 87 ✅
- [x] (1000, 0) → 期望 100，实际 100 ✅
- [x] (300, 2) → 期望 30，实际 30 ✅

### §6 业务自查 / Business self-check

- [x] 业务自查清单已过项 / passed（规则还原 ✅、边界已列 ⚠️见下方开发补丁）

---

## 开发评审 / Dev Review

**Reviewer: @bob-backend — 结论：需修复后合并 / Needs changes before merge**

### 发现的 AI 初稿问题 / Issues found in the AI draft

1. ⚠️ **负数/超范围输入**：`amount=-50` 会算出负折扣。→ 补输入校验。
2. ⚠️ **浮点精度**：`(amount - discount) * 0.1` 存在浮点误差（如 0.1+0.2≠0.3）。→ 用 Decimal 处理金额。
3. ⚠️ **参数语义**：`vip_level` 未校验范围，空值/None 会 TypeError。→ 加默认与边界。
4. 🐛 **业务口径偏差**：满减规则写的是 `elif`（不叠加），但业务 §1 说"满减基础上再打折"——折扣是叠加的，`elif` 只命中一档满减，**符合业务** ✅（此处仅为确认，非 bug）。

### 开发补充的修复 commit / Hardening commits pushed to this branch

```python
from decimal import Decimal

def calc_discount(amount, vip_level=0):
    """阶梯折扣：满减 + 会员折扣。金额以分为单位传入，避免浮点。"""
    if not isinstance(amount, (int, Decimal)) or amount <= 0:
        raise ValueError("amount must be a positive number")
    vip_level = int(vip_level or 0)
    if vip_level < 0:
        vip_level = 0

    amount_d = Decimal(amount)
    discount = Decimal(0)

    # 满减：不叠加，取更高档
    if amount_d >= 1000:
        discount += Decimal(100)
    elif amount_d >= 500:
        discount += Decimal(30)

    # 会员 9 折基于满减后金额
    if vip_level >= 2:
        discount += (amount_d - discount) * Decimal("0.1")

    return int(discount)  # 单位：分 / cents
```

**修复内容 / Fixes:**
- 输入校验（正数 + 类型） / input validation
- `Decimal` 替代 float，消除精度问题 / Decimal to kill float precision
- `vip_level` 空值/负数防护 / guard null & negative
- 明确金额单位为"分"的文档 / documented cent-unit
- ✅ 业务自查中"边界未完全列出"的项，由开发在本 PR 补齐

### §8 测试 / Tests

- 业务原 3 case 全部通过 / original 3 cases pass
- 新增边界 case：(0,0) raise ✅ / (-100,1) raise ✅ / 超大金额无溢出 ✅

### §9 合并判定 / Decision

- [x] ✅ 通过，可合并 / Approved — @alice-product 已确认业务口径一致；@bob-backend 确认技术加固完成，接管技术责任。

---

## 这个范例展示的要点 / Key takeaways from this example

1. **业务方不需要会 Debug float 精度** —— 那是开发补丁的活儿。
2. **业务方必须能看出"elif 不叠加"是否符合自己的规则** —— 这是业务侧不可外包的核心能力。
3. **开发不重写，只加固** —— 同样的函数，业务初稿 + 开发修复，协作而非替代。
4. **责任声明让双方都敢签字** —— 业务对规则负责，开发对技术负责，各管一摊。
