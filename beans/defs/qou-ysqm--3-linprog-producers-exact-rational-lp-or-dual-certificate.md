---
# qou-ysqm
$schema: bean/1.0.0
title: 'Exact LP for the 3 paper-cited linprog producers: exact rational LP or an exact dual certificate'
status: in-progress
type: task
priority: normal
tags:
    - exact-solutions
    - compute-accuracy
    - lp-sdp-duals
created_at: 2026-12-11T05:08:17Z
updated_at: 2026-12-11T15:55:00Z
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
