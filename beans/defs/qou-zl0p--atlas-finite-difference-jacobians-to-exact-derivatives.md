---
# qou-zl0p
$schema: bean/1.0.0
title: 'master_atlas_jacobian_80dps: replace finite-difference Jacobians (≈45–50 good digits of 80) with exact derivatives'
status: in-progress
type: task
priority: normal
tags:
    - exact-solutions
    - compute-accuracy
created_at: 2026-12-11T05:08:17Z
updated_at: 2026-12-11T17:35:00Z
parent: qou-n72n
---

`computations/master_atlas_jacobian_80dps.py` takes dO/dq₀ (and the implicit dq₀/d(m_p/m_e) via Φ_p′) by central differences, at eps = 1e-30 and eps_q = 1e-31, for every observable. Measured at #13420: swapping only the VSEPR angle routine moved the theta_* `jacobian.dO_dq0` at ~1e-46 relative, so the 80-digit `jacobian` and `sigma_pred` strings carry roughly 45–50 good digits; the rest are manufactured.

Route: analytic derivatives (closed forms differentiated symbolically, or implicit-function derivatives of the stationarity equations for the angles), or mpmath `diff` with a verified error bound; otherwise serialize each Jacobian at its own width. Re-stamp two-step; the base arm must reproduce the committed atlas first.

## Done when

Every Jacobian entry in `master-atlas-80dps.witness.json` is exact to its serialized width, checked at two working precisions.

Claimed 2026-12-11T17:35Z by thread 'Drain the strangulation milestones' (session_01VQDpPg2RGjqg4fd6gi7hFe), branch `claude/sleepy-sagan-34c977` (joins PR #13529). Owner picked this slice on a card the same day. Precision increase.
