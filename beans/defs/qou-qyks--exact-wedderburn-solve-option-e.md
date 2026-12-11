---
# qou-qyks
$schema: bean/1.0.0
title: 'Exact Wedderburn weight solve in option_e_phase1_h3_cross_check (np.linalg.lstsq on a consistent 6x3 system)'
status: todo
type: task
priority: normal
tags:
    - exact-solutions
    - compute-accuracy
created_at: 2026-12-11T18:00:00Z
updated_at: 2026-12-11T18:00:00Z
parent: qou-n72n
---

`computations/option_e_phase1_h3_cross_check.py` line 157 solves `TR_M[i] = sum_lambda y_lambda chi_lambda(b_i)` with `np.linalg.lstsq` on float64 traces. The system is consistent (it is the Wedderburn decomposition of the Markov trace), so this is an exact linear solve, not a fit. The producer also exits 1 on main.

Exact route: traces chi_lambda(b_i) in Q(q) from the seminormal form, solve the 6x3 system exactly (any 3 independent rows), check the other 3 rows vanish exactly.

## Done when

y_lambda are exact rational functions (or exact values at the pinned q), the residual is exactly 0, and the producer exits 0.

Found by the qou-zxm2 runtime call count (2026-12-11, main 143504f39); see qou-zxm2 for the method.
