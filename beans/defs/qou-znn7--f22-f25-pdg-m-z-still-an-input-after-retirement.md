---
# qou-znn7
$schema: bean/1.0.0
title: 'F22/F25: PDG M_Z still an input after retirement'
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

M_Z = 91.1876 (PDG) enters via M_Z_anchor and is read from COMPARISON_BOUNDARY_EXPERIMENTAL in the Sirlin probe; F22 (61200d8b387/dc36ea373d5) and F25 (14b9cdd4212) retirements drained names, not the input.

2026-12-25T16:08:12Z: register status changed per owner ruling in https://github.com/litlfred/qou/pull/19344 (bean qou-rg25).

## 2026-12-30 — Verification Block (Wave-2 `qou-5vkl` owner-rulings reconciliation)
- **Owner ruling:** `docs/coordination/owner-rulings.md:2277,2438` (`2026-12-25` `#19344` relabelling; `2026-12-26 22:48Z` *"F25 status cell reworded; it stays External input"* alongside two-stage $M_Z$ propagation).
- **Landed on `origin/main` (`1416b836a58e`):** Merged PR `#19344` (`a7d776b4865`), PR `#20033` (`ba75f81cf27`), and PR `#21575` (`a82ac979392`); verified live in `folio/meqou-foundations/introduction/intro-named-choices.md:104,107` (`F22` and `F25` both marked `External input`, documenting two-stage $M_Z$ propagation and every remaining external input).
