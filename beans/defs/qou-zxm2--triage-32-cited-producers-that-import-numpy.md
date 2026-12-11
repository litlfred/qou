---
# qou-zxm2
$schema: bean/1.0.0
title: 'Triage the 32 remaining paper-cited producers that import numpy (float64 exposure + numerical search)'
status: todo
type: task
priority: normal
tags:
    - exact-solutions
    - compute-accuracy
created_at: 2026-12-11T05:08:17Z
updated_at: 2026-12-11T05:08:17Z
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
