---
# qou-ugh9
$schema: bean/1.0.0
title: 'Replace the float64 npz seminormal cache of mass_at_3A_proper for chi_sym_alt_closed_form, h2s_chirality_residue_s3_holonomy, hybridization_sp_gap_braid'
status: completed
type: task
priority: normal
tags:
    - exact-solutions
    - compute-accuracy
created_at: 2026-12-11T18:00:00Z
updated_at: 2026-12-15T12:10:00Z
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

## Note (2026-12-11)

The mpf route exists but is off by default: `QOU_H3A_MPF=1` in `computations/mass_at_3A_proper.py` (`_H3A_MPF`, `_q_pair`). Its comment says turning it on changes every value past digit ~16 for ~20 consumers and costs about 642x at dim 162 (beans qou-d8gq, qou-2tuv). Either the three cited producers set it per run, or seminormal entries are built over Q(q) (`_cached_seminormal` at a sympy Symbol). Both change cited values beyond digit 16, so the choice belongs to the steward.

## 2026-12-15 — reconciled, completed (milestone drain round 2, batch massformula-ntable-exact, https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Done on main: cc71868e17 sets QOU_H3A_MPF=1 in all three cited producers (chi_sym_alt_closed_form, h2s_chirality_residue_s3_holonomy, hybridization_sp_gap_braid), so the seminormal blocks are built at mpf and the float64 npz cache is off their value path.
