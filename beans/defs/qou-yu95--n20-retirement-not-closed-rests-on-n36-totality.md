---
# qou-yu95
$schema: bean/1.0.0
title: 'N20 retirement not closed: rests on N36 + totality'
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

N20 (retired in #18966 via NTableWave6WaveBHardRoots) closes using totality, which was half of N20, and drops the one-generator quadratic level requirement. Its cited premise N36 is a former named choice cited to DHR statistics, not extended to slot levels.

2026-12-25T16:08:12Z: register status changed per owner ruling in https://github.com/litlfred/qou/pull/19344 (bean qou-rg25).

## 2026-12-30 — Verification Block (Wave-2 `qou-5vkl` owner-rulings reconciliation)
- **Owner ruling:** `docs/coordination/owner-rulings.md:2277,2343,2755` (`2026-12-25` `#19344` reopen; `2026-12-26` `N18` level premise; `2026-12-29 17:50Z` *"N20 is one choice: each slot level, read as a strand, has a finite degree; one generator, quadratic and totality are derived"*).
- **Landed on `origin/main` (`1416b836a58e`):** Merged PR `#19344` (`a7d776b4865`) and `2026-12-29` register update; verified live in `folio/meqou-foundations/introduction/intro-named-choices.md:1,9,71,76,154` (`N20` counted again and narrowed to finite slot-strand degree).
