---
# qou-kbr1
$schema: bean/1.0.0
title: 'klein-bring rank-3 slopes: r = 1 realisation by a z-graded coloured-Jones A-polynomial companion is unproved (moved to the scope remark)'
status: todo
type: task
priority: normal
tags:
    - restale-fix-2026-12-18
    - eightfold-way
created_at: 2026-12-18T17:00:00Z
updated_at: 2026-12-19T03:40:00Z
parent: b9cj
---

`thm:klein-bring-rational-j-disjointness-and-rank3-qdiff-slopes` item 3 used to say the palindromic valuation profile `(0, -r, -r, 0)` is realised at `r = 1` by the `z`-graded coloured-Jones `A`-polynomial companion, citing `garoufalidis-le-2005`. No companion was written down, no coefficient valuation was computed, and the locator was not checked. Fix branch `claude/fix14-f4-2026-12-18` (owner tap "Fix all 14 (standing rule)", 2026-12-18) moved that sentence to `rem:klein-bring-rational-j-disjointness-and-rank3-qdiff-slopes-scope` and proved the `r = 2` and `r = 4` realisations in Lean (`gluonCompanion3_laurent_valuations`, `fig8Companion3_laurent_valuations`).

To close: write the rank-3 companion of an explicit coloured-Jones recurrence (figure-eight, Garoufalidis–Lê q-holonomic recurrence, with a verified locator), compute its coefficient lowest-order profile with `HasLowestQOrder`, and either prove it is `(0, -1, -1, 0)` or record that it is not.
