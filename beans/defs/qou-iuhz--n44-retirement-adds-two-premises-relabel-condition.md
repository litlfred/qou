---
# qou-iuhz
$schema: bean/1.0.0
title: 'N44 retirement adds two premises: relabel Conditional'
status: completed
type: bug
priority: high
tags:
    - fit-audit-2026-12-25
created_at: 2026-12-25T14:40:00Z
updated_at: 2026-12-30T11:50:00Z
parent: qou-nt00
---

Finding of the 2026-12-25 retirement fit audit (docs/audits/2026-12-25-ntable-ftable-retirement-fit-audit.md (PR pending, branch claude/retirement-fit-audit-2026-12-25)). Audit only: no row was changed; what to do with the row is the owner's call.

N44 (retired in #18952, N44AndN69AlgebraicClosures sections 1-2, #18941) assumes cell factors are natural-number powers of a sixth root and that each carries N34's Z/3 grading. Both are new premises.

2026-12-25T16:08:12Z: register status changed per owner ruling in https://github.com/litlfred/qou/pull/19344 (bean qou-rg25).

## 2026-12-30 — Verification Block (Wave-2 `qou-5vkl` owner-rulings reconciliation)
- **Owner ruling:** `docs/coordination/owner-rulings.md:2277,2754` (`2026-12-25` `#19344` reopen; `2026-12-29 18:03Z` *"N44 is reworded to the smaller choice and stays counted as Conditional"*).
- **Landed on `origin/main` (`1416b836a58e`):** Merged PR `#19344` (`a7d776b4865`) and `MathlibExt.CellSplit` narrowing; verified live in `folio/meqou-foundations/introduction/intro-named-choices.md:1,15,76,150` (`N44` counted as `Conditional`, citing `MathlibExt.CellSplit.equal_split` and `three_splits` with no sixth root or colour grading assumed).
