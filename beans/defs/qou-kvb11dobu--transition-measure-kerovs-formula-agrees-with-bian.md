---
# qou-kvb11dobu
$schema: bean/1.0.0
title: 'Transition measure: Kerov''s formula agrees with Biane''s equation (1.1)'
status: completed
type: task
priority: high
created_at: 2026-12-23T23:10:59Z
updated_at: 2026-12-24T08:15:46Z
---

Issue #18566. Biane math/0006111 eq. (1.1) defines the transition measure by an integral equation; Lean used Kerov's product formula with no proof that they agree.

PROVED 2026-12-23 23:20Z (lane 2, branch lane2-biane, bundle lane2-bundle-2026-12-22/biane.bundle): boundary of the rotated diagram (mem_iff_add_lt_boundary, any ordered commutative ring with floor), Kerov's weights solve (1.1), unique among probability measures (equation_iff_eq_transitionMeasure), Cauchy transform determines a finite measure on R (reusable, MathlibExt/CauchyTransformUnique).

Open: independent reading, PR.


## 2026-12-24, backlog lane 2 (evening)

2026-12-24 independent reading passed; now for all finite measures; PR 18582.


## 2026-12-24, backlog lane 2 (evening)

Done: PR #18582 merged 2026-12-24 07:22Z (40f3fdaa99): equation_iff_eq_transitionMeasure, ext_of_cauchyTransform; issue #18566 closed.
