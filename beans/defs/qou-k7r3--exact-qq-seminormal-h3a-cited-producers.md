---
# qou-k7r3
$schema: bean/1.0.0
title: 'Exact Q(q) seminormal blocks for the three cited H_3A producers (follow-up to qou-ugh9)'
status: completed
type: task
priority: normal
tags:
    - exact-solutions
    - compute-accuracy
created_at: 2026-12-11T17:40:00Z
updated_at: 2026-12-11T20:30:00Z
parent: qou-n72n
---

PR 13550 (qou-ugh9) moved `chi_sym_alt_closed_form`, `h2s_chirality_residue_s3_holonomy` and `hybridization_sp_gap_braid` from the float64 npz cache to mpf blocks (`QOU_H3A_MPF=1`). The project prefers exact values, so this bean does the exact step: call `_cached_seminormal(shape, q)` with a sympy Symbol (the symbolic path already exists, held in memory) and reduce every cited trace in Q(q) before evaluating at the pin.

These producers use small shapes ((3), (2,1) and the chi_sym shapes), so the symbolic build is cheap. Expected payoff: the h2s chiral characters on (2,1), now about 1e-71 at mpf, become exactly 0 as rational functions.

## Done when

The three witnesses record their cited quantities as exact elements of Q(q), with 80-digit values at q_0, and any identically-zero quantity is shown as exactly 0.

## Done (2026-12-11, PR 13602)

h2s: both (2,1) lone-pair characters are identically 0 in Q(q), asserted. hybridization: s on (3) is exactly q^3. chi_sym_alt_closed_form stays on mpf: its blocks are 1-dimensional and its precision is set by the colour offset delta.
