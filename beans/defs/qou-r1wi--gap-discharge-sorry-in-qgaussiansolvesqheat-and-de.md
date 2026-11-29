---
# qou-r1wi
title: 'GAP: discharge sorry in qGaussianSolvesQHeat and decide the δ0 limit form'
status: todo
type: task
tags:
    - narrative-proof
created_at: 2026-11-29T16:33:46Z
updated_at: 2026-11-29T16:33:46Z
parent: qou-uisz
---

q-gaussian-solves-q-heat.lean states ∂_t G_q = q^{-2} Σ ∂_i² G_q with a cited sorry. Discharge by direct differentiation (chain rule through Real.rpow and Real.exp along coordinate lines in EuclideanSpace). Separately decide whether lim_{t↓0} G_q = δ0 should be stated as weak convergence of the measures G_q(t,x)dx to the Dirac measure, and formalise it.

From the narrative-proof owner-items pass, 2026-11-29.
