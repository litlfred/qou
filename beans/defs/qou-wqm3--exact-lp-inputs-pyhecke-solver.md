---
# qou-wqm3
$schema: bean/1.0.0
title: 'Exact LP inputs and backend for 4 pyhecke lp_dual_solver producers (rho_k_h3a_gg_trajectory, borromean-axial-coupling, lp_confinement_nf_forcing, hbond_vdw_sdp)'
status: completed
type: task
priority: normal
tags:
    - exact-solutions
    - compute-accuracy
created_at: 2026-12-11T18:00:00Z
updated_at: 2026-12-11T21:00:00Z
parent: qou-n72n
---

- `computations/rho_k_h3a_gg_trajectory.py`: `scipy.optimize.linprog` x2 via `pyhecke/lp_dual_solver.py` lines 1300-1312 (scipy backend, float marginals).
- `computations/borromean-axial-coupling.py` line 235: float pairing `u_A @ GRAM_INV[ix_(A,A)] @ obs_A` after the LP.
- `computations/lp_confinement_nf_forcing.py` lines 171-184: float64 Gram diagonal fed to the solver.
- `computations/hbond_vdw_sdp.py` lines 172-173: float64 `np.diag([tr_ep, tr_em])` fed to clarabel-MPFR (50 dps).

Exact route: `computations/exact_lp.py` from PR 13503 (box, capacity-box and single-equality L1 closed forms with dual certificates), or an exact rational dual certificate checked in Fractions on the active set; build inputs from exact traces, not float64.

## Done when

Each LP optimum and dual is exact (or certified by an exact dual check), with inputs never passing through float64.

Found by the qou-zxm2 runtime call count (2026-12-11, main 143504f39); see qou-zxm2 for the method.

## Progress (2026-12-11, PR 13599)

exact_lp.simplex_lp_min plus as_lp_dual_result give the closed form for a positive diagonal Gram. Done: rho_k_h3a_gg_trajectory (G = I, costs at mpf), lp_confinement_nf_forcing (exact over Q), hbond_vdw_sdp (mpf). Open: borromean-axial-coupling, which has a general 6x6 Gram read from the float gram-matrix-dual witness. It needs the exact Q(q) Gram (qou-vhbw) and a general exact LP certificate.

## Progress 3 (2026-12-11, PR 13620): borromean done, bean complete

The operator-selection LP on the H_3 Gram has an exact certificate, recorded in `exact_gram_h3.operator_selection_certificate()`:
- t = G e_0, because b_0 = 1.
- Dual: y* = e_0, y0* = 0.
- Primal: x* = v/(1·v), where v is the sign radical, so Gx* = 0.
- The gap is 0 identically in q.
- The dual optimum is unique, so A* = {0} needs no tolerance.

Consequences:
- borromean-axial-coupling uses the certificate. Both pairings are (G⁺)_00 = (2q¹⁰+4q⁸+4q⁶+4q⁴+2q²+1)/((q⁴+1)(q²−q+1)²(q²+q+1)²), so g_A = 1 identically in q.
- molecular-frobenius-lp solves the same LP, so it uses the same certificate.
- The other three producers in this bean were done in PR 13599.
