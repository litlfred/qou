---
# qou-qfdt
$schema: bean/1.0.0
title: 'N69 retirement is a restatement: Lean assumes both requirements'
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

N69 (retired in #18952, N44AndN69AlgebraicClosures sections 3-4) takes both chosen requirements as hypotheses and proves them equivalent to N23's E_Z. On the cited rank-2 Markov trace tau(N)=0, so uniqueness holds only modulo the (1,1,1) block; the register row omits this.

2026-12-25T16:08:12Z: register status changed per owner ruling in https://github.com/litlfred/qou/pull/19344 (bean qou-rg25).

## 2026-12-30 — Verification Block (Wave-2 `qou-5vkl` owner-rulings reconciliation)
- **Owner ruling:** `docs/coordination/owner-rulings.md:2277,2747,2765` (`2026-12-25` `#19344` reopen; `2026-12-29 19:40Z / 20:12Z` splitting `N69` into `def:average-over-strands` + explicitly assumed charge-part identification).
- **Landed on `origin/main` (`1416b836a58e`):** Merged PR `#19344` (`a7d776b4865`) and PR `#21562` (`5b4e317eaee`); verified live in `folio/meqou-foundations/introduction/intro-named-choices.md:1,7,71,114,151` (`N69` counted again, explicitly documenting uniqueness modulo the `(1,1,1)` block on the cited trace).
