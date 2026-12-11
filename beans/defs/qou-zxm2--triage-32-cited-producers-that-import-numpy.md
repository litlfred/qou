---
# qou-zxm2
$schema: bean/1.0.0
title: 'Triage the 32 remaining paper-cited producers that import numpy (float64 exposure + numerical search)'
status: completed
type: task
priority: normal
tags:
    - exact-solutions
    - compute-accuracy
created_at: 2026-12-11T05:08:17Z
updated_at: 2026-12-11T18:00:00Z
parent: qou-n72n
---

At #13420, 33 producers behind witnesses cited from `folio/**.md|.ts` import numpy. One is fixed (`molecular_angle_master_table.py`). The other 32 need triage: is numpy in the VALUE path (float64 exposure), and is there a numerical search (optimiser, eigen-solve used as a root find, finite differences)? An import is not exposure: decide by a runtime call counter, as in the `qou-oiz3` method, not by grep.

- `computations/atom_level_wedderburn_tower.py`
- `computations/atomic_chirality_residue.py`
- `computations/binding_k_solver.py`
- `computations/borromean-axial-coupling.py`
- `computations/bring_chiral_fibre_figure.py`
- `computations/bring_trefoil_cinquefoil_channel.py`
- `computations/chi_sym_alt_closed_form.py`
- `computations/close_321_weinberg_gap.py`
- `computations/co_bond_order_active_set.py`
- `computations/confinement-operator-selection.py`
- `computations/gram-matrix-dual.py`
- `computations/h2-integer-lp.py`
- `computations/h2o_angle_q2_symmetric_block.py`
- `computations/h2s_bring_residual_mixing.py`
- `computations/h2s_chirality_residue_s3_holonomy.py`
- `computations/h2s_lone_pair_asymmetry.py`
- `computations/hbond_vdw_sdp.py`
- `computations/probes/he4_sdp_compositional_probe.py`
- `computations/hybridization_sp_gap_braid.py`
- `computations/intermediate_knot_detection.py`
- `computations/lp_confinement_nf_forcing.py`
- `computations/molecular_angle_derive_related.py`
- `computations/molecular_angle_symmetric_block_general.py`
- `computations/molecular_braid_angle_table.py`
- `computations/molecular-frobenius-lp.py`
- `computations/nf_transition_lifting.py`
- `computations/option_e_phase1_h3_cross_check.py`
- `computations/per_nucleon_shift_derivation.py`
- `computations/rho_k_h3a_gg_trajectory.py`
- `computations/rho_k_h3a_lp_dual.py`
- `computations/snappy_cusp_seeding.py`
- `computations/staircase_ew_residual_conjecture.py`

## Done when

Each of the 32 is classified as (i) no value-path numpy, (ii) float64 with an exact route, filed as a child of qou-n72n, or (iii) float64 with no exact source, stated as such in the witness.

## Triage result (2026-12-11, runtime call count on main 143504f39)

Method: `sys.setprofile` counter over numpy/scipy C and Python calls, run of each producer, call sites recorded as file:line. Shared baseline in every pyhecke importer: one float64 `np.linalg.pinv` at import (`tools/pyhecke/python/pyhecke/gram.py:457`, `G_PINV`), value path only where `G_PINV` is used (filed in qou-vhbw).

(i) no value-path numpy (7): atomic_chirality_residue, nf_transition_lifting, bring_trefoil_cinquefoil_channel, h2s_bring_residual_mixing, h2s_lone_pair_asymmetry, h2-integer-lp (LP result `tolist` only), bring_chiral_fibre_figure (figure only; not run here, matplotlib absent). They still run the import-time pinv above.

(ii) float64 with an exact route (23):
- already done in PRs: h2o_angle_q2_symmetric_block, molecular_angle_derive_related, molecular_angle_symmetric_block_general, molecular_braid_angle_table (PR 13492, qou-7k0l); co_bond_order_active_set, rho_k_h3a_lp_dual (PR 13503, qou-ysqm)
- qou-s53q: atom_level_wedderburn_tower, staircase_ew_residual_conjecture
- qou-ugh9: chi_sym_alt_closed_form, h2s_chirality_residue_s3_holonomy, hybridization_sp_gap_braid
- qou-vhbw: binding_k_solver, close_321_weinberg_gap, molecular-frobenius-lp, gram-matrix-dual, confinement-operator-selection
- qou-qyks: option_e_phase1_h3_cross_check
- qou-wqm3: rho_k_h3a_gg_trajectory, borromean-axial-coupling, lp_confinement_nf_forcing, hbond_vdw_sdp
- qou-j2lh: intermediate_knot_detection, snappy_cusp_seeding (snappy absent, count pending)

(iii) no exact source (1): per_nucleon_shift_derivation (least-squares fit on EMPIRICAL_SHIFT); labelling filed in qou-i9i6.

Not runnable here (1): probes/he4_sdp_compositional_probe (missing input witness), in qou-i9i6.

Runs that fail on main: binding_k_solver (TypeError, mpf format), option_e_phase1_h3_cross_check (exit 1).
