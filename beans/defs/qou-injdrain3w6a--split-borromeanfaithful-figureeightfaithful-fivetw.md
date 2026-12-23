---
# qou-injdrain3w6a
$schema: bean/1.0.0
title: 'Split BorromeanFaithful, FigureEightFaithful, FiveTwoFaithful: drain 9 of per-theorem debt'
status: completed
type: task
priority: high
created_at: 2026-12-23T15:59:01Z
updated_at: 2026-12-23T20:55:53Z
---

Owner card 2026-12-23 15:57:54Z ("Add both, merge with the fifteen", DR-1857) admits a growth of 9 on the ratchet
transcendental-per-theorem for three files of the injectivity set (issue #18369): BorromeanFaithful, FigureEightFaithful,
FiveTwoFaithful. Temporary: owner ruling 2026-12-19, "Not permanent admit on strangulations. Need to fix once others land."

## Done when
- each of the three files holds one archimedean statement; the algebra over ℤ[i], ℤ[ω] and the cubic ring lives outside QOU/Transcendental;
- `scripts/transcendental-per-theorem-audit.py` shows debt 0 for the three files;
- the baseline is shrunk, not grown.


## 2026-12-23, backlog lane 2 (evening)

2026-12-23 17:05Z: done on branches lane2-uqcentre and lane2-torus, before any growth reached main. Each of the three theorems now also proves that every element except 1 moves every point of H^3 (placed_free), so each file has one archimedean statement; transcendental-per-theorem-audit gives debt 0 for all three. Close when the seventeen-set pull request merges.


## 2026-12-23, backlog lane 2 (evening)

PR #18497 merged 2026-12-23T20:54Z (merge be7a183cd4). The three theorems are now `borromeanHolonomyOver_injective_free`, `rileyHolonomy₄₁_injective_free`, `rileyHolonomy₅₂_injective_free`; the per-theorem debt of the three files is 0, and the debt diff of the merged head was clean on all 14 ratchets.
