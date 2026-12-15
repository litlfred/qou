---
# qou-rn0v
$schema: bean/1.0.0
title: 'GAP: q-Gaussian Lean variance is halved (qGaussianVariance should be 2nt/q²)'
status: completed
type: task
priority: normal
tags:
    - narrative-proof
created_at: 2026-11-29T16:33:45Z
updated_at: 2026-12-15T13:28:40Z
parent: qou-uisz
---

In information-theory/q-gaussian-solves-q-heat.lean, qGaussianVariance q t n := n*t/q^2, but exp(-q²|x|²/(4t)) has per-coordinate variance 2t/q² (total 2nt/q²). Change the def to 2*n*t/q^2 and qGaussian_variance to σ²q² = 2nt and σ² < 2nt (same field_simp / div_lt_iff₀ + nlinarith proof). The two remarks were already corrected. Verify with lean-direct once a Mathlib cache is restored.

From the narrative-proof owner-items pass, 2026-11-29.


2026-12-15 13:10Z (thread File and reconcile unfiled and exposition beans): PR #14699 (issue #14698, owner card "Correct all three") with the merge steward; complete on merge.


2026-12-15 13:30Z (thread File and reconcile unfiled and exposition beans): done, PR #14699 merged (owner card "Correct all three").
