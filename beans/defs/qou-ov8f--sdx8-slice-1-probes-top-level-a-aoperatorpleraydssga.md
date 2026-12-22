---
# qou-ov8f
$schema: bean/1.0.0
title: 'sdx8 slice 1/8: exact roots, fits and identifications in probes top-level A (A_operator_p…leray_dss_ga) (54 files)'
status: completed
type: task
priority: normal
tags:
    - nonexact-compute
    - strangler
    - stabilization
created_at: 2026-12-22T17:40:00Z
updated_at: 2026-12-22T18:15:00Z
parent: qou-sdx8
---

Slice 1 of qou-sdx8, carved 2026-12-22 by measuring `python3 scripts/nonexact-compute-audit.py --json` on main 63191e01e9 (clusters rootfind, fit, identify only). This slice: 54 files, rootfind 71, fit 34, identify 9.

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
- `computations/probes/A_operator_per_interface_probe.py`: fit 1
- `computations/probes/accuracy_conditional_discharge_probe.py`: rootfind 3
- `computations/probes/allpairs_distance_decay_probe.py`: rootfind 1
- `computations/probes/alpha_em_dyson_chain_probe.py`: rootfind 1
- `computations/probes/aomega_m3_pretzel_level2_stokes_probe.py`: rootfind 4
- `computations/probes/aomega_m3_pretzel_remainder_from_ptolemy_probe.py`: identify 1
- `computations/probes/arrow_a_stateintegral_saddle.py`: fit 2
- `computations/probes/b3_dense_sdp_wedderburn_projector.py`: fit 2
- `computations/probes/binding_lp_with_inter_nucleon_bonds_probe.py`: fit 2
- `computations/probes/binding_window_is_a_dual_vertex_hysteresis_probe.py`: fit 2, rootfind 3
- `computations/probes/block_transposition_lift_probe.py`: rootfind 1
- `computations/probes/bn_minus_bp_brane_tower_parity_probe.py`: rootfind 2
- `computations/probes/bn_minus_bp_winding_iterate_probe.py`: rootfind 2
- `computations/probes/borromean_jones_1loop_torsion.py`: fit 3
- `computations/probes/bring_cubic_monodromy_probe.py`: rootfind 2
- `computations/probes/bring_monodromy_braid_lift_probe.py`: rootfind 2
- `computations/probes/bring_monodromy_full_twist_probe.py`: rootfind 2
- `computations/probes/bring_reeb_layered_nastokes_probe.py`: rootfind 3
- `computations/probes/bring_residue_energy_probe.py`: rootfind 1
- `computations/probes/c1_residue_tower_sw_seed_probe.py`: rootfind 3
- `computations/probes/channel_asymmetry_letter_family_bound_probe.py`: rootfind 1
- `computations/probes/chi_content_single_mode_probe.py`: rootfind 2
- `computations/probes/collision_open_issues_canonical_rho_gamow_probe.py`: rootfind 1
- `computations/probes/colour_cubic_abelian_twist_holonomy_probe.py`: rootfind 1
- `computations/probes/colour_cubic_branch_locus_and_residue_vanishing_probe.py`: rootfind 3
- `computations/probes/colour_cubic_branch_monodromy_probe.py`: rootfind 1
- `computations/probes/coordination_surface_deficit_probe.py`: fit 3
- `computations/probes/cyclotomic_depth3_dimension_synthesis_probe.py`: identify 2
- `computations/probes/electrical_collision_network_probe.py`: rootfind 1
- `computations/probes/electroweak_mw_mz_weinberg_higgs_probe.py`: rootfind 3
- `computations/probes/ew_vev_fixed_point_slot_sensitivity_probe.py`: rootfind 1
- `computations/probes/fivetwo_chirality_frame_vs_snappy_probe.py`: identify 1
- `computations/probes/frobenius_gram_delta_lambda_probe.py`: rootfind 11
- `computations/probes/frobenius_repose_probe.py`: fit 1
- `computations/probes/gamma_gamma_shell_region_probe.py`: fit 2
- `computations/probes/gap_a4_T12_bring_discriminant_scaffold_probe.py`: rootfind 1
- `computations/probes/gap_a4_T14_q_hermite_resolvent_probe.py`: rootfind 1
- `computations/probes/graded_binding_sign_convention_probe.py`: fit 5
- `computations/probes/ground_state_ordering_convention_independence_probe.py`: rootfind 2
- `computations/probes/gt_matrix_pslq_probe.py`: identify 1
- `computations/probes/h3a_frobenius_gram_offdiagonal_probe.py`: fit 2
- `computations/probes/he4_9_3_trace_dominant_correction_probe.py`: identify 1
- `computations/probes/he_nu_sdp_barfold_h9_test.py`: fit 2
- `computations/probes/he_nu_sdp_saturation_obstruction.py`: fit 2
- `computations/probes/higgs_algebraic_invariants_audit_probe.py`: rootfind 3
- `computations/probes/hyperbolic_surface_law_probe.py`: rootfind 1
- `computations/probes/jones_1loop_c0_calibration_fig8.py`: fit 3
- `computations/probes/k_versus_selected_operator_probe.py`: fit 2
- `computations/probes/keystone_qbessel_tricomi_c0q_nodes.py`: rootfind 2
- `computations/probes/keystone_qhankel_eq2_vacuum_row.py`: rootfind 2
- `computations/probes/koide_topological_protection_whitehead_probe.py`: rootfind 1
- `computations/probes/lambda_scale_homflypt_skein_recursion_probe.py`: identify 3
- `computations/probes/lepton_bundle_nahm_probe.py`: rootfind 1
- `computations/probes/leray_dss_galerkin_search.py`: rootfind 2

## 2026-12-22 18:10Z batch 1 (PR #17427, issue #17425)
5 files converted to exact_algebraic (gap_a4_T12, gap_a4_T14, bring_reeb_layered_nastokes, koide_topological_protection_whitehead, colour_cubic_abelian_twist_holonomy). Value moved: koide-topological-protection-whitehead-probe.witness.json vol_52 term, relative 4.99e-47 (old findroot iterate less exact); no block cites it.

Released to todo after batch 1 (lattice-stiffness thread is at its limit): 49 files remain. Next easy wins: the remaining mp.polyroots / findroot on rational polynomials (colour_cubic_branch_locus first call, gap files done); the lstsq/linprog probes probably need exclusions with reasons or exact Fraction solves. Build on branch claude/sdx8-slice1-ov8f-2026-12-22 or start fresh from main after PR 17427 merges.

## 2026-12-22 claimed (thread "Prove the 3D binding network conjectures", session https://claude.ai/code/session_01Qmmkt6Arwjk4z3miAFLHFc)
Working in batches; each batch is its own PR to the merge steward.

## 2026-12-22 batch 2 (PR #17459, stacked on #17427)
Done: alpha_em_dyson_chain, ew_vev_fixed_point_slot_sensitivity, electrical_collision_network, lepton_bundle_nahm, and the bring_cubic_monodromy, bring_monodromy_braid_lift and bring_monodromy_full_twist branch points. colour_cubic_branch_monodromy is excluded with a reason (continuation on a complex loop), as are the loop continuations in the three Bring files. No value moved. 41 files remain; next: the transcendental brackets (bring_residue_energy, hyperbolic_surface_law, allpairs) need a certified-bracket helper; colour_cubic_branch_locus picks polyroots()[0], whose order is unspecified, so check that the chosen root is unchanged.

## 2026-12-22 batch 3 (PR #17508, stacked on #17459)
Done: colour_cubic_branch_locus (exact double root modulo the discriminant), ground_state_ordering, channel_asymmetry, and the electroweak_mw_mz, higgs_algebraic_invariants and accuracy_conditional_discharge Schwinger cubics (certified_real_root). The M_Z log-running fixed point is excluded with a reason in 2 files. No committed value moved.

## 2026-12-22 18:3xZ drum thread (session_01Qmmkt5LeXbk4ouGh7HoCAR) takes the remainder
The 3D-binding thread did batches 1–3 (PRs #17427, #17459 and #17508, each stacked on the one before) and has stopped work on this item. Batch 4 covers the 36 files still counted on 17508's head (215dd891f64). It is on branch claude/sdx8-ov8f-batch4, stacked on 17508.
Batch 4 is done: PR #17553 (issue #17552), stacked on #17508. The last 36 files are at zero for rootfind, fit and identify:
- 3 changed: exact roots in bring_reeb, a certified cubic in collision_open_issues, and a measured-inverse label in allpairs.
- 33 excluded, each with a reason.

No value moved. I reran the three changed probes against #17508's head, and both their output and their witnesses are identical. The audit check is green and the strangler is clean. The item is finished once #17427, #17459, #17508 and #17553 merge.

## Closed 2026-12-22

Done. Every file in this slice is now exact, certified, labelled measured-inverse, or excluded with a reason. Landed on main via combined PR litlfred/qou#17572 (merged 2026-12-22T19:36Z; head e4fc2e6b511), which also carried #17481 and #17553. Gates at that head: exactness audit green (0 new, 0 grown), strangler clean, KG PASS, paper preflight pass.
