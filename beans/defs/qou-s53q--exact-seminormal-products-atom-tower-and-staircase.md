---
# qou-s53q
$schema: bean/1.0.0
title: 'Exact seminormal products in atom_level_wedderburn_tower and staircase_ew_residual_conjecture (scipy.sparse float64 + ARPACK eigs)'
status: todo
type: task
priority: normal
tags:
    - exact-solutions
    - compute-accuracy
created_at: 2026-12-11T18:00:00Z
updated_at: 2026-12-11T20:30:00Z
parent: qou-n72n
---

- `computations/atom_level_wedderburn_tower.py`: 2397 scipy.sparse float64 products of seminormal matrices at lines 90-91, with `float(d_for_ctype(...))` added to the diagonal; seminormal matrices come from `pyhecke/syt_prefix_cache.py` as float64 sparse.
- `computations/staircase_ew_residual_conjecture.py`: 86975 sparse matmuls at line 313 and `scipy.sparse.linalg.eigs` (ARPACK, a numerical eigen-search) near line 320.

Exact route: seminormal entries are rational functions of q (Young orthogonal form at rational q, or `_cached_seminormal` at a sympy Symbol as in PR 13492); traces of word products are exact in Q(q). Replace ARPACK by an exact characteristic polynomial and certified root isolation, or drop the eigenvalue sample if only traces are cited.

## Done when

Both witnesses are produced without float64 on the value path, and the cited numbers are unchanged to their printed width (or the change is stated).

Found by the qou-zxm2 runtime call count (2026-12-11, main 143504f39); see qou-zxm2 for the method.

## Note (2026-12-11)

Not started. The float runs take about 10 min (atom tower) and 8 min (staircase, 87k sparse matmuls plus ARPACK). mpf object matrices cost about 642x (mass_at_3A_proper note), so an exact route needs structure: traces of word products from SYT-path sums, or block-diagonal characters via Murnaghan-Nakayama-type q-formulas, rather than dense products.
