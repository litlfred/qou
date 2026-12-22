---
# qou-0png
$schema: bean/1.0.0
title: 'sdx8 slice 7/8: exact roots, fits and identifications in computations/qbeta (56 files)'
status: in-progress
type: task
priority: normal
tags:
    - nonexact-compute
    - strangler
    - stabilization
created_at: 2026-12-22T17:40:00Z
updated_at: 2026-12-22T17:40:00Z
parent: qou-sdx8
---

Slice 7 of qou-sdx8, carved 2026-12-22 by measuring `python3 scripts/nonexact-compute-audit.py --json` on main 63191e01e9 (clusters rootfind, fit, identify only). This slice: 56 files, rootfind 68, fit 6, identify 4.

## What to do, per call site
- **Root found by iteration** (findroot, brentq, nsolve, np.roots, …): replace it with a named root of an explicit ℤ-polynomial plus a root selector (an isolating rational interval), computed exactly (template: qou-sdx2, FiveTwoCollisionExact). If the equation is transcendental, keep the numeric solve but bracket the root in a rational interval with a proved sign change, and label it so.
- **Fit / optimiser** (minimize, curve_fit, lstsq, linprog, cvxpy, …): replace it with the exact solution (normal equations over ℚ, an exact LP/SDP certificate checked in rationals), or record it with a reason in `scripts/nonexact-compute-exclusions.json` when the fit is itself the object of study, e.g. a probe testing a fit. A fit to measured data must stay labelled as such: no fitting except CAL-1/2/3.
- **PSLQ / identify**: prove the identification (an exact check, or Lean), or label it "numerically identified" in the producer, the witness and any block that cites it.
- **Dead or retired producer**: retire it with `scripts/retire-to-fsh-guts.sh`; never delete it.

## Done when
Every file below is either at zero for rootfind/fit/identify in `nonexact-compute-audit.py`, or listed with a reason in the exclusions file. `python3 scripts/nonexact-compute-audit.py --check` passes. Then `--rebaseline` is run (a drain only, never `--admit`).

## How to check that no committed value moves
For each producer you change, re-run it from the repo root on your branch and compare each witness it writes against main's copy with metadata dropped (commitSha, computedAt, durationMs, scriptHash, environment, engineVersion, provenance/headSha, gitCommit, guard_digits, compute_dps). Numbers must agree to the witness's own printed precision.
- **Any value that moves is reported, not re-baselined:** list it on this bean with the old value, the new value and the relative move, and post it on the beans or blocks that cite the witness before committing.
- An exact value that replaces a float should agree with the old float to the float's digits.
- Compute chores go straight to the merge steward. No owner card is needed unless a value moves.

## Files
- `computations/qbeta/d1b_52_cusp_shape_bar_parity_probe.py`: rootfind 1
- `computations/qbeta/fbor_normalisation_barsymmetry_probe.py`: rootfind 1
- `computations/qbeta/kc21_kc22_glyph_and_anchor_robustness_check.py`: rootfind 1
- `computations/qbeta/qbeta_bring_elliptic_generator_probe.py`: rootfind 1
- `computations/qbeta/qbeta_bring_embedding_magnitude_probe.py`: rootfind 1
- `computations/qbeta/qbeta_bring_tau0_and_jet_tower_closure_probe.py`: rootfind 1
- `computations/qbeta/qbeta_c3_barodd_gluing_newton_solve.py`: rootfind 1
- `computations/qbeta/qbeta_c3_barodd_knot_operator_gram_probe.py`: fit 1
- `computations/qbeta/qbeta_c3_barodd_pole_cusp_phase_probe.py`: rootfind 1
- `computations/qbeta/qbeta_c3_barodd_pole_seed_newton_probe.py`: rootfind 2
- `computations/qbeta/qbeta_c3_borel_pade_deformed_meridian_probe.py`: rootfind 2
- `computations/qbeta/qbeta_c3_borel_pade_deformed_rungs_probe.py`: rootfind 1
- `computations/qbeta/qbeta_c3_borel_pade_resummation_probe.py`: rootfind 1
- `computations/qbeta/qbeta_c3_exact_volume_boost_enhancement_probe.py`: rootfind 1
- `computations/qbeta/qbeta_c3_geometric_channel_q0star_probe.py`: rootfind 1
- `computations/qbeta/qbeta_c3_imq_qstar_ladder_amplification_probe.py`: rootfind 1
- `computations/qbeta/qbeta_c3_phib_quantum_saddle_probe.py`: rootfind 1
- `computations/qbeta/qbeta_c3_qstar_k31_repin_probe.py`: rootfind 2
- `computations/qbeta/qbeta_c3_swing_selfdual_pole_vs_ladder_probe.py`: rootfind 1
- `computations/qbeta/qbeta_cds1_terminus_status_probe.py`: rootfind 1
- `computations/qbeta/qbeta_ck_local_taylor_around_u0_probe.py`: rootfind 1
- `computations/qbeta/qbeta_ck_recurrence_first_cut.py`: rootfind 1
- `computations/qbeta/qbeta_d_eigenphase_four_strand_probe.py`: rootfind 1
- `computations/qbeta/qbeta_d_frame_ladder_structure_probe.py`: rootfind 2
- `computations/qbeta/qbeta_d_frame_z_determinations_experimental_budget_probe.py`: rootfind 1
- `computations/qbeta/qbeta_decay_functional_unification_protium_probe.py`: rootfind 2
- `computations/qbeta/qbeta_discriminant_curve_in_q_probe.py`: rootfind 1
- `computations/qbeta/qbeta_dladder_barodd_borel_pade_laplace_probe.py`: rootfind 1
- `computations/qbeta/qbeta_dladder_extension_singularity_probe.py`: rootfind 1
- `computations/qbeta/qbeta_dladder_generating_function_structure_probe.py`: rootfind 1
- `computations/qbeta/qbeta_dladder_jackson_qborel_acceleration_probe.py`: rootfind 1
- `computations/qbeta/qbeta_dladder_parity_odd_singularity_even_order_probe.py`: rootfind 1
- `computations/qbeta/qbeta_dladder_qborel_leroy_resummation_probe.py`: rootfind 1
- `computations/qbeta/qbeta_eta_singularity_probe.py`: rootfind 2
- `computations/qbeta/qbeta_fibre_partial_projection_kills_whole_locus_probe.py`: rootfind 1
- `computations/qbeta/qbeta_h4_sign_block_proof_search.py`: identify 2
- `computations/qbeta/qbeta_jacobi_anger_tower_general.py`: rootfind 2
- `computations/qbeta/qbeta_kc19_kappatilde_barodd_source_test.py`: rootfind 1
- `computations/qbeta/qbeta_knot_operator_ilp_h6_tower_probe.py`: fit 5
- `computations/qbeta/qbeta_magnitude_taylor_qstar_probe.py`: rootfind 1
- `computations/qbeta/qbeta_odd_channel_stokes_borel_probe.py`: rootfind 1
- `computations/qbeta/qbeta_ohtsuki_kappa_vs_ck_direct_comparison.py`: rootfind 1
- `computations/qbeta/qbeta_option_e_required_level_probe.py`: rootfind 3
- `computations/qbeta/qbeta_phib_2loop_nz_saddle_a1_probe.py`: rootfind 1
- `computations/qbeta/qbeta_qbessel_crossanchor_smoothness_refutation.py`: rootfind 2
- `computations/qbeta/qbeta_qstar_closed_form_dilog_probe.py`: rootfind 2
- `computations/qbeta/qbeta_quantum_trace_rank_family_probe.py`: rootfind 1
- `computations/qbeta/qbeta_reeb_tower_jacobi_anger.py`: rootfind 3
- `computations/qbeta/qbeta_reeb_tower_jacobi_anger_physical_weight.py`: rootfind 2
- `computations/qbeta/qbeta_residue_followup_pslq_periods.py`: identify 2
- `computations/qbeta/qbeta_sp2_diagonal_crossing_probe.py`: rootfind 1
- `computations/qbeta/qbeta_stokes3_largeorder_amplitude_fit.py`: rootfind 1
- `computations/qbeta/qbeta_stokes3_largeorder_amplitude_probe.py`: rootfind 1
- `computations/qbeta/qbeta_udeform_map_constraint_probe.py`: rootfind 1
- `computations/qbeta/qbeta_z_symbolic_borromean_crosscheck.py`: rootfind 1
- `computations/qbeta/qstar_anchor_interval_convention_probe.py`: rootfind 3

## 2026-12-22 claimed by "Build knot-theory Lean layer" (session_01Qmmkt6YsGenE59W7DeRwEr)
