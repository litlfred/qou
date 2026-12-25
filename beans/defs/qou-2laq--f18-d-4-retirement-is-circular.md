---
# qou-2laq
$schema: bean/1.0.0
title: 'F18 [d<=4] retirement is circular'
status: todo
type: bug
priority: high
tags:
    - fit-audit-2026-12-25
    - needs-owner
created_at: 2026-12-25T14:40:00Z
updated_at: 2026-12-25T16:08:12Z
parent: qou-myts
---

Finding of the 2026-12-25 retirement fit audit (docs/audits/2026-12-25-ntable-ftable-retirement-fit-audit.md (PR pending, branch claude/retirement-fit-audit-2026-12-25)). Audit only: no row was changed; what to do with the row is the owner's call.

F18 (retired in #18966, NTableRootReductionN70F18Bridge): (115,-333,218) = -(1,1,1) x (123,-95,-210), the SM N_H=1 slopes, so T(B) = -1320(N_H - 1) holds by construction (TriangleThresholdChargeClassification.lean:66-73).

2026-12-25T16:08:12Z: register status changed per owner ruling in https://github.com/litlfred/qou/pull/19344 (bean qou-rg25).
