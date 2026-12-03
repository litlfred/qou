---
# qou-7wv0
title: 'Gravity D: induced gravity from the categorical Dirac operator (spectral action) — open, unlikely'
status: todo
type: task
priority: low
created_at: 2026-11-29T16:44:45Z
updated_at: 2026-11-29T16:44:45Z
parent: qou-e5dy
---

1/G as the second heat-kernel coefficient of D_∇². Obstacles: D_∇ is finite-dimensional per tower level (no Λ² growth), the Fefferman metric is Lorentzian, and Λ is a new scale.

Source: /mnt/project-files/gravity-newton-g-2026-11-29/report.md (filed 2026-11-29 by the thread "File today's explorations under milestones").

## 2026-12-03: PR #11032 (issue #11030)
prop:dirac-power-expansion (QOU/Core/DiracPowerExpansion.lean, sorry-free): over a generic ring, t(D^4) splits into 6 rotation classes; the first quadratic-curvature term is q^-4 t(X^4). With nabla and xi fixed, tr(D^k) does not depend on int_A, so powers of D give no R_int term: gravity has to be added (N27/N28). Still open: (1) define wedge_q so F wedge *F is typed; (2) compute t(D^4) on an explicit H_3 fibre; (3) whether the categorical trace equals the Frobenius form int_A (N13-type).
