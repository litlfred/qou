---
# qou-ef5s
$schema: bean/1.0.0
title: 'N66 retirement: domain-wall clause absorbed into N64, which does not state it'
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

N66 (retired in 39f2e684bbb / #18934) is closed by NTableCrossRowEquivalences (#18922), which only matches formulas to N18, N32, N64; the extra-direction/domain-wall clause is said to be absorbed into N64, but N64 does not state it.

2026-12-25T16:08:12Z: register status changed per owner ruling in https://github.com/litlfred/qou/pull/19344 (bean qou-rg25).

## 2026-12-30 — Verification Block (Wave-2 `qou-5vkl` owner-rulings reconciliation)
- **Owner ruling:** `docs/coordination/owner-rulings.md:2277,2397` (`2026-12-26 16:39Z`, *"N66 retired into N64's third clause"* / *"State it in N64, retire N66"*).
- **Landed on `origin/main` (`1416b836a58e`):** Merged PR `#19344` (`a7d776b4865`) and `43a30c17261`; verified live in `folio/meqou-foundations/introduction/intro-named-choices.md:1,10,66,146` (`N64` explicitly states the extra-direction domain-wall boundary hopping clause and `N66` is retired into `N32`, `N18`, and `N64`).
