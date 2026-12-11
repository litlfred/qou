---
# qou-zl0p
$schema: bean/1.0.0
title: 'master_atlas_jacobian_80dps: replace finite-difference Jacobians (≈45–50 good digits of 80) with exact derivatives'
status: completed
type: task
priority: normal
tags:
    - exact-solutions
    - compute-accuracy
created_at: 2026-12-11T05:08:17Z
updated_at: 2026-12-11T19:05:00Z
parent: qou-n72n
---

`computations/master_atlas_jacobian_80dps.py` takes dO/dq₀ (and the implicit dq₀/d(m_p/m_e) via Φ_p′) by central differences, at eps = 1e-30 and eps_q = 1e-31, for every observable. Measured at #13420: swapping only the VSEPR angle routine moved the theta_* `jacobian.dO_dq0` at ~1e-46 relative, so the 80-digit `jacobian` and `sigma_pred` strings carry roughly 45–50 good digits; the rest are manufactured.

Route: analytic derivatives (closed forms differentiated symbolically, or implicit-function derivatives of the stationarity equations for the angles), or mpmath `diff` with a verified error bound; otherwise serialize each Jacobian at its own width. Re-stamp two-step; the base arm must reproduce the committed atlas first.

## Done when

Every Jacobian entry in `master-atlas-80dps.witness.json` is exact to its serialized width, checked at two working precisions.

Claimed 2026-12-11T17:35Z by thread 'Drain the strangulation milestones' (session_01VQDpPg2RGjqg4fd6gi7hFe), branch `claude/sleepy-sagan-34c977` (joins PR #13529). Owner picked this slice on a card the same day. Precision increase.

- 2026-12-11T18:30Z (thread 'Drain the strangulation milestones'): done on PR #13529 (commit 4a7f59211, merged head 8360c3791), awaiting the steward. Each Jacobian entry and Φ_p′ is now a central difference taken at two arms, (dps 195, step 1e-60) and (dps 225, step 1e-70). The two must agree to 85 digits, more than the 80 serialized, or the producer raises. The worst disagreement is 2.1e-118, recorded in `anchors.deriv_max_arm_disagreement`. The old entries were good to 58–60 of 80 digits; the bean's estimate was 45–50. Only the Jacobian, σ_pred and z_comb strings and `q0_proton_sigma` move, and no prediction changes. Before the change, the base arm reproduced the committed atlas (0 differing fields). The new witness is byte-identical under mpmath 1.3.0 and 1.4.1. Checks: KG PASS, strangler clean, precision-gates shows the same 9 pre-existing RED. Not done: the Rust port crates/qou-values (solvers.rs ~L1185, witness.rs ~L95) still uses its own ε = 1e-31/1e-28 difference. Filed qou-afvn: `--render-markdown` is stale and reverts owner-ruled Annex A text. Close this bean when #13529 lands.

- 2026-12-11T19:05:00Z (thread 'Drain the strangulation milestones'): completed on main by a sibling session: commit 6a65264f3 (4th-order stencil, two passes at 200/260 dps, agreement < 1e-90, worst ~1e-155). PR #13529 took main's version. The Rust port gap in crates/qou-values is still open and moves to bean qou-rz0p.
