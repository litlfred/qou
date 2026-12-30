---
# qou-0ylb
$schema: bean/1.0.0
title: 'F29 retirement: Lean takes continuum laws as hypotheses'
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

F29 (268730afbf7, 64->0): the 19 Lean modules take e.g. the Chandrasekhar formula and quadrupole luminosity as hypotheses and prove ring rearrangements; probes only gained cross-check blocks; the ratchet exempts probes that mention a Lean module and witness.

2026-12-25T16:08:12Z: register status changed per owner ruling in https://github.com/litlfred/qou/pull/19344 (bean qou-rg25).

## 2026-12-30 — Verification Block (Wave-2 `qou-5vkl` owner-rulings reconciliation)
- **Owner ruling:** `docs/coordination/owner-rulings.md:2277,2279` (`2026-12-25 15:55Z`, *"Reopen the N rows and relabel the F rows that the 2026-12-25 fit audit found not closed"*).
- **Landed on `origin/main` (`1416b836a58e`):** Merged PR `#19344` (`a7d776b4865`); verified live in `folio/meqou-foundations/introduction/intro-named-choices.md:110` (`F29` relabelled `External formula: the Lean takes the continuum laws as hypotheses and the probes are unchanged`).
