---
# qou-isow
title: 'Scorecard: composite beta row uses lattice-Coulomb binding (B_3d_beta), production uses corpus Coulomb'
status: todo
type: bug
priority: high
tags:
    - compute-accuracy
created_at: 2026-12-04T09:40:22Z
updated_at: 2026-12-04T09:40:22Z
parent: qou-2tzh
---

Probe computations/probes/composite_beta_error_split (commit 037d5d833): on the 1009 measured beta- transitions the row's 59.9 % median is computed on B_3d_beta; on production B_pred (PR 11205 corpus Coulomb) the median is 176 %. The page shows a binding row and a beta row from two different binding models. Fix = rescore the row on B_pred (number gets worse) or label the row as the lattice-Coulomb model. Owner call (content/number change on the accuracy page).
