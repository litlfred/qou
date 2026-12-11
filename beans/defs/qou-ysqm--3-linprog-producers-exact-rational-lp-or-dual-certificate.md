---
# qou-ysqm
$schema: bean/1.0.0
title: 'Exact LP for the 3 paper-cited linprog producers: exact rational LP or an exact dual certificate'
status: completed
type: task
priority: normal
tags:
    - exact-solutions
    - compute-accuracy
    - lp-sdp-duals
created_at: 2026-12-11T05:08:17Z
updated_at: 2026-12-11T19:05:00Z
parent: qou-n72n
---

These producers solve LPs with float64 scipy.optimize.linprog behind cited witnesses:

- `computations/benzene_assembly_spine.py`: a box-bounded knapsack used to count vertices
- `computations/co_bond_order_active_set.py`: linprog ×3, plus one minimize
- `computations/rho_k_h3a_lp_dual.py`: linprog ×6

Route: solve the LP in exact rational arithmetic (Fraction simplex), or keep the solve and verify an EXACT dual certificate (primal and dual feasibility, and complementary slackness, checked in ℚ or mpmath) per the lp-sdp-duals rule. Emit `y0_star`, `y_star`, `active_set`, `primal_obj`, `dual_obj` and `duality_gap`.

Caution (compute-precision-auditor memory, 2026-12-04): these LP forms are NOT the `min t·x, Σx = n, Gx ≥ 0` form `lp_dual_solver.py` supports, so "re-routing" changes the problem. Extend the solver, or certify in place.

## Done when

Each witness carries an exact optimum with a verified dual certificate, and no float64 linprog remains in a value path.


Claimed 2026-12-11T15:55Z by thread 'Drain the strangulation milestones' (session_01VQDpPg2RGjqg4fd6gi7hFe), branch `claude/sleepy-sagan-34c977`. Precision increase (ask-owner exemption 1). Plan: exact rational LP + verified dual certificate in each of the three producers, re-stamp witnesses, lower the nonexact-compute baseline.

- 2026-12-11T17:20Z (thread 'Drain the strangulation milestones'): PR #13529 is open, ready for review, head 6ef01d1bb43d. New `computations/lp_closed_form.py` has the closed-form knapsack, box and weighted-ℓ¹ LPs with KKT certificates (exact in Q for rational input, to a recorded tolerance at mp.dps for mpf input). Its self-test includes 200 random brute-force comparisons. The three producers now have no `linprog`, and their witnesses are re-stamped: earlier values are unchanged, and rho-k gains ~25 digits (gap 1e-70, closure residual 0, same unique vertices). Checks: KG PASS; strangler diff clean (12 ratchets). precision-gates shows the same 9 RED as the untouched base, so none come from this PR. Follow-ups: qou-9l34 (nonexact-compute is blind to linprog) and qou-c45y (CO marginals are still float64). Close this bean when #13529 lands.

- 2026-12-11T19:05:00Z (thread 'Drain the strangulation milestones'): completed on main by a sibling session: commit aa2819a9a (`computations/exact_lp.py`, session_01VQDpPfcS8dACXjL34swuJs) did the same slice first. PR #13529 merged main and took main's versions. Our duplicate `lp_closed_form.py` went to fsh-guts `retired-computations/` (bin commit 4a948febc), not deleted. qou-9l34 stays open.
