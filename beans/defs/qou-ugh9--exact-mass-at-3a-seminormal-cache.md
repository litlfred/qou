---
# qou-ugh9
$schema: bean/1.0.0
title: 'Replace the float64 npz seminormal cache of mass_at_3A_proper for chi_sym_alt_closed_form, h2s_chirality_residue_s3_holonomy, hybridization_sp_gap_braid'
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

`computations/mass_at_3A_proper.py` lines 434-447 load seminormal matrices from a float64 `.npz` disk cache. Three cited producers read their values through it:

- `computations/chi_sym_alt_closed_form.py` (64 asarray at line 174)
- `computations/h2s_chirality_residue_s3_holonomy.py` (float traces)
- `computations/hybridization_sp_gap_braid.py` (float trace, `np.real`)

Exact route: the module already has an mpf seminormal builder (comment near line 255); make it the default for cited runs, or build the matrices over Q at rational q.

## Done when

The three witnesses are produced from exact or certified matrices, with no npz float64 on the value path.

Found by the qou-zxm2 runtime call count (2026-12-11, main 143504f39); see qou-zxm2 for the method.
