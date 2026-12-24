---
# qou-fst5
$schema: bean/1.0.0
title: 'TL2 x TL3 in TL5: wall-number filtration in Lean, and the 6j overlap with the cellular basis'
status: completed
type: task
priority: medium
tags:
    - filtration
    - hecke
created_at: 2026-12-17T13:37:44Z
updated_at: 2026-12-17T13:37:44Z
parent: qou-fst0
---

Probe T9: wall number (arcs joining positions {1,2} to {3,4,5}) is even and sub-additive; level 0 is the product TL2 x TL3 (10 of 42 diagrams); levels 0,2,4 have 10,27,5 diagrams. Formalise; the overlap coefficients (6j) belong to the N18 worker and the 6j infrastructure sibling.

## 2026-12-22 closed: met on main
`QOU/BraidsAndKnots/TLWallNumberFiltration.lean` (661cb26290, on main since 2026-12-20): 42 diagrams, wall numbers 0, 2, 4 on 10, 27, 5 of them (`wall_counts`), always even (`wall_even`), sub-additive under stacking (`wall_subadditive`), level 0 closed with 10 = 2 x 5 diagrams (`level_zero_closed`, `level_zero_count`). The 6j overlap coefficients belong to the N18 worker, as the item says.
