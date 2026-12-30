---
# qou-2laq
$schema: bean/1.0.0
title: 'F18 [d<=4] retirement is circular'
status: completed
type: bug
priority: high
tags:
    - fit-audit-2026-12-25
created_at: 2026-12-25T14:40:00Z
updated_at: 2026-12-30T11:50:00Z
parent: qou-myts
---

Finding of the 2026-12-25 retirement fit audit (docs/audits/2026-12-25-ntable-ftable-retirement-fit-audit.md (PR pending, branch claude/retirement-fit-audit-2026-12-25)). Audit only: no row was changed; what to do with the row is the owner's call.

F18 (retired in #18966, NTableRootReductionN70F18Bridge): (115,-333,218) = -(1,1,1) x (123,-95,-210), the SM N_H=1 slopes, so T(B) = -1320(N_H - 1) holds by construction (TriangleThresholdChargeClassification.lean:66-73).

2026-12-25T16:08:12Z: register status changed per owner ruling in https://github.com/litlfred/qou/pull/19344 (bean qou-rg25).

## 2026-12-30 — Verification Block (Wave-2 `qou-5vkl` owner-rulings reconciliation)
- **Owner ruling:** `docs/coordination/owner-rulings.md:2277,2372,2429` (`2026-12-25` `#19344` reopen; `2026-12-26 16:40Z` & `21:59Z` *"F18: one Higgs doublet, as a corollary of N12"* / *"Retire F18 after 20083"*).
- **Landed on `origin/main` (`1416b836a58e`):** Merged PR `#19344` (`a7d776b4865`) and PR `#20083` (`1054a87400d` / `9df04807b4e`); verified live in `folio/meqou-foundations/introduction/intro-named-choices.md:117,155` (`Retired (derived from N12)` with zero Standard-Model beta-function slope input).
