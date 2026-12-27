# Preregistration: tests of the categorical-action principles

Audit: [`docs/audits/2026-12-27-principles-from-categorical-action.md`](../../../docs/audits/2026-12-27-principles-from-categorical-action.md).
Owner chose "PR, then test binding line" (2026-12-27 03:12Z) and then "Do all" (03:12Z).
This file is committed alone, before any score is computed. Every test here is a comparison only:
nothing is wired, no production weight changes, and no measured value enters a proof.

## B1. Does one face-weight change carry the T10 volume and surface gaps?

**Input, already on main.** `computations/probes/heavy_overbinding_macroscopic/t10-bulk-vertex.json`
(PR 19850 thread). It gives, under `c_fcc`:
- the gap `dB = model − AME = g_v·A + g_s·A^(2/3)` over 2,150 bulk nuclides, with `g_v`, `g_s` and their
  standard errors;
- for each vertex class `k` and each of the 8 heavy shells, the class's per-nucleon contribution `y_k(A)`.

No producer is re-run.

**Hypothesis (audit §2).** The bulk sees the face and tetrahedron weights only through `2w_f + w_t`,
and the face weight alone carries a boundary cost. So the hypothesis is that the gap is one change of
the face weight. Scaling class `k` by `(1 + x)` moves the model by `x·(v_k·A + s_k·A^(2/3))`, where
`y_k(A) = v_k + s_k·A^(−1/3)` is fitted over the 8 shells exactly as T10 fitted `v_k`. One class
removes both gaps only if

    R_k := s_k / v_k   equals   R_obs := g_s / g_v.

**Uncertainty.** `σ(R_obs)` comes from the T10 standard errors, combined as if independent
(`|R|·sqrt((σ_gs/g_s)² + (σ_gv/g_v)²)`); the covariance is not stored and the producer is not re-run
for it. `σ(R_k)` comes from the 8-shell least-squares covariance of `(v_k, s_k)` by the delta method.
`σ = sqrt(σ(R_obs)² + σ(R_face)²)`.

**Predictions, fixed now.**
- **B1a (the test).** `|R_face − R_obs| ≤ 2σ`. Pass: the face weight is a candidate single carrier.
  Fail: one face-weight change cannot close both gaps.
- **B1b.** The required scale `x_face = −g_v / v_face` is reported. It is a diagnostic, not a
  coefficient.
- **B1c (reported only, not scored).** `R_k` and `x_k` for the other five classes (`b_pair`, `b_like`,
  `w_tet`, `w_hinge`, `oct`). A hit for a class other than the face is **not** support for the
  hypothesis and is not a candidate: picking the class that matches would be selection against the
  target.
- **B1d (reported only).** The bulk-neutral direction the identity predicts, `δw_f = δ`, `δw_t = −2δ`:
  its volume part `δ·(v_face/w_face − 2·v_tet/w_tet)` and surface part, to show whether the identity
  holds in the production cell energy (it need not, because each face carries an isospin factor).

**What a pass would and would not mean.** A pass makes "the face weight is underived and is the
surface cost" a candidate for the binding thread, as a conjecture with no wiring. It would not fix
`w_face`. A fail is a scope-(a) negative: the gap is not one face-weight change in this cell energy.

## P2 and P3

Preregistered in later sections of this file, each committed before its own run.
