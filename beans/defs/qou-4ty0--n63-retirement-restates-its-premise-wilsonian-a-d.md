---
# qou-4ty0
$schema: bean/1.0.0
title: 'N63 retirement restates its premise (Wilsonian a^(D-4) weight)'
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

N63 (retired into N64 in #18966) rests on a Wilsonian a^(D-4) weight that assumes couplings dimensionless in lattice units: the premise restated, not derived.

2026-12-25T16:08:12Z: register status changed per owner ruling in https://github.com/litlfred/qou/pull/19344 (bean qou-rg25).

- 2026-12-26T22:26Z: owner tapped "Add clause, retire N63" (2026-12-26 21:39:04Z). The assumption is now the fourth clause of N64 (couplings of the lattice action, in units of a, lie in the vacuum ring), with `thm:lattice-weight-cut`; tree level only, loop corrections open. Issue #20191; the pull request opens when #20033 is merged.

## 2026-12-30 — Verification Block (Wave-2 `qou-5vkl` owner-rulings reconciliation)
- **Owner ruling:** `docs/coordination/owner-rulings.md:2277,2417` (`2026-12-26 21:39Z`, *"Add clause, retire N63"* — `N64` gains the explicit vacuum-ring lattice-coupling clause, with `thm:lattice-weight-cut`).
- **Landed on `origin/main` (`1416b836a58e`):** Verified live in `folio/meqou-foundations/introduction/intro-named-choices.md:1,10,64,73,153` (`N64` explicitly states *"The couplings, in units of a, are elements of the vacuum ring, so they carry no second length. This holds at tree level only"*, and `N63` is retired into `N64` citing `thm:lattice-weight-cut`).
