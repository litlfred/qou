---
# qou-isow
$schema: bean/1.0.0
title: 'Scorecard: composite beta row uses lattice-Coulomb binding (B_3d_beta), production uses corpus Coulomb'
status: completed
type: bug
priority: high
tags:
    - compute-accuracy
created_at: 2026-12-04T09:40:22Z
updated_at: 2026-12-05T09:55:00Z
parent: qou-2tzh
---

Probe computations/probes/composite_beta_error_split (commit 037d5d833): on the 1009 measured beta- transitions the row's 59.9 % median is computed on B_3d_beta; on production B_pred (PR 11205 corpus Coulomb) the median is 176 %. The page shows a binding row and a beta row from two different binding models. Fix = rescore the row on B_pred (number gets worse) or label the row as the lattice-Coulomb model. Owner call (content/number change on the accuracy page).

## 2026-12-05 — housekeeping check (thread "Tidy binding and beta beans")
Fixed on main by PR #11266 (merged 2026-12-04, user tap 15:03Z): ACCURACY.md Table 3.4b now labels the 60.5 % row "lattice-Coulomb binding ... kept for comparison (not the production binding)", and the β-decay assessment gives the production-binding median (166.8 % over 1,009 transitions, 228 exothermic) beside it. Both readings the bean asked for are on the page. Checked against main 3e553d3ac. Completed.
