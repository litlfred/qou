---
# qou-19tn
$schema: bean/1.0.0
title: 'sdx8 slice 3/8: exact roots, fits and identifications in probes top-level C (53 files)'
status: todo
type: task
priority: normal
tags:
    - nonexact-compute
    - strangler
    - stabilization
created_at: 2026-12-22T17:40:00Z
updated_at: 2026-12-30T00:01:49Z
parent: qou-sdx0
---

Slice 3 of qou-sdx8, carved 2026-12-22 by measuring `python3 scripts/nonexact-compute-audit.py --json` on main 63191e01e9 (clusters rootfind, fit, identify only). This slice: 53 files, rootfind 85, fit 10, identify 17.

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
- `computations/probes/qbeta_5two_route42_extended_bloch_anchor_probe.py`: rootfind 3
- `computations/probes/qbeta_5two_route43_flattened_rogers_probe.py`: rootfind 2
- `computations/probes/qbeta_5two_route44_flattening_torsor_probe.py`: rootfind 2
- `computations/probes/qbeta_5two_route45_continuation_flattening_probe.py`: rootfind 2
- `computations/probes/qbeta_5two_route46_bookkeeping_complete_probe.py`: rootfind 4
- `computations/probes/qbeta_5two_route47_rogers_closed_form_probe.py`: rootfind 3, identify 2
- `computations/probes/qbeta_5two_route48_not_general_probe.py`: rootfind 3
- `computations/probes/qbeta_5two_route49_neumann_kernel_probe.py`: rootfind 2, identify 3
- `computations/probes/qbeta_5two_route58_proof_path_probe.py`: rootfind 2, identify 2
- `computations/probes/qbeta_5two_route5_branch_data_probe.py`: rootfind 1
- `computations/probes/qbeta_5two_route70_sum_rule_proved_probe.py`: rootfind 2
- `computations/probes/qbeta_5two_route72_kummer_unit_circle_probe.py`: rootfind 2
- `computations/probes/qbeta_5two_route73_law_of_sines_radial_probe.py`: rootfind 2
- `computations/probes/qbeta_5two_route74_snappy_gluing_symbolic_probe.py`: rootfind 2
- `computations/probes/qbeta_5two_route7_enhanced_dilog_branch_freedom_probe.py`: rootfind 2
- `computations/probes/qbeta_5two_route8_envelope_deformation_cyclotomic_probe.py`: rootfind 3
- `computations/probes/qbeta_5two_saddle_sum_rule_and_provenance_probe.py`: rootfind 1
- `computations/probes/qbeta_5two_theorem3_shape_u_probe.py`: rootfind 1
- `computations/probes/qbeta_5two_v3_from_borel_poles_probe.py`: rootfind 1
- `computations/probes/qbeta_borel_conformal_pade_probe.py`: rootfind 1
- `computations/probes/qbeta_c3_deformed_median_discontinuity_probe.py`: rootfind 1
- `computations/probes/qbeta_ck_basis_constrained_pslq.py`: identify 1
- `computations/probes/qbeta_double_twist_lovejoy_osburn_probe.py`: rootfind 2, identify 2
- `computations/probes/qbeta_g3_5two_sector_prony.py`: rootfind 1
- `computations/probes/qbeta_g3_aomega_residue_first_number.py`: rootfind 3
- `computations/probes/qbeta_habiro_p8_identification_probe.py`: rootfind 1
- `computations/probes/qbeta_kappa_large_order_bridge_probe.py`: rootfind 2, identify 1
- `computations/probes/qbeta_phib_saddle_fluctuation_complex_meridian_probe.py`: rootfind 1
- `computations/probes/qbeta_qsqrt3_borel_pslq_probe.py`: identify 1
- `computations/probes/qbeta_route75_multiknot_gluing_symbolic_probe.py`: identify 1
- `computations/probes/qbeta_substrate_meridian_branchpoint_probe.py`: rootfind 2
- `computations/probes/qclt_qbessel_little_qjacobi_contraction_probe.py`: rootfind 4
- `computations/probes/qgol_stability_region_convention_d.py`: rootfind 1
- `computations/probes/regular_rep_modulus_spread_probe.py`: rootfind 1
- `computations/probes/round87_rationalstateintegral_cusptorsion_bringhomology_goldendilog_costintransseries_probe.py`: rootfind 1
- `computations/probes/row_cap_is_one_boundary_probe.py`: rootfind 2
- `computations/probes/scorecard_vewd_mk_mpi_audit_probe.py`: rootfind 2
- `computations/probes/tetraplectic_nahm_quadratic_classification_probe.py`: rootfind 2
- `computations/probes/the_torsion_half_is_not_an_invariant_probe.py`: rootfind 1
- `computations/probes/twisted_torsion_gap_exploration_probe.py`: rootfind 5
- `computations/probes/two_bridge_cusp_rows_apoly_probe.py`: rootfind 1
- `computations/probes/two_bridge_layered_nz_probe.py`: rootfind 1, identify 1
- `computations/probes/two_term_qed_derivation_joint_pin_probe.py`: rootfind 4
- `computations/probes/w1_palindromic_involution_lifts_probe.py`: rootfind 1
- `computations/probes/weak_kms_passivity_couplings_and_tau_n_probe.py`: rootfind 1
- `computations/probes/wedderburn_sdp_extreme_point.py`: fit 1
- `computations/probes/wenzl_level_family.py`: rootfind 2
- `computations/probes/wenzl_level_tower_verify.py`: rootfind 1
- `computations/probes/which_functional_the_substrate_extremises_probe.py`: fit 7
- `computations/probes/x050_50a_hecke_gate_probe.py`: fit 2
- `computations/probes/xq_habiro_2param_probe.py`: identify 2
- `computations/probes/xq_habiro_element_search_probe.py`: rootfind 1
- `computations/probes/xq_habiro_multiblock_probe.py`: identify 1

_2026-12-22T17:45:49Z_ — Claimed by Antigravity swarm (Wave 1, Worker 3 — branch antigravity/sdx8-slice3-batch1-2026-12-22).

_2026-12-22T18:40:52Z_ — Batch 1 READY PR #17541 (issue #17539, head `c5cb0825bf70`, 8 probes / 18 rootfind call sites -> 0, 8/8 witnesses bit-for-bit identical to main, 4 also gained q0Anchor stamp, KG-UPDATE PASS). Rolling into Batch 2.

_2026-12-22T19:23:21Z_ — Batch 2 READY PR #17568 (Refs #17539, head `56156494bd5d`, 10 probes / 16 rootfind sites -> 0; cumulative **18/53 files, 34 call sites** drained across #17541 + #17568; also fixed pre-existing `int(c)` charpoly truncation bug in `tetraplectic_nahm_quadratic_classification_probe.py`, KG-UPDATE PASS). Rolling into Batch 3.

_2026-12-22T20:02:15Z_ — Batch 3 READY PR #17579 (Refs #17539, head `0c55fa0ae206`, 8 probes / 22 call sites drained [17 rootfind + 5 identify]; cumulative **26/53 files, 56 call sites** drained across #17541, #17568, #17579, KG-UPDATE PASS). Rolling into Batch 4.

_2026-12-22T20:31:58Z_ — Batch 4 READY PR #17627 (Refs #17539, head `f4ab758ba204`, 6 probes / 16 rootfind sites -> 0; cumulative **32/53 files, 72 call sites** drained across #17541, #17568, #17579, #17627, KG-UPDATE PASS).
- Remaining 21 files triaged: 1 slow (~17m) computable (`the_torsion_half_is_not_an_invariant_probe`), 8 open-PR-conflicted (6 in #17409, 1 in #17458, 1 in #17574), 2 missing VM libs (`snappy`/`cypari`: route74/75), 10 genuine multi-term PSLQ/Borel-Pade/LP-SDP study probes (exclusion candidates).

- **2026-12-23T09:01:00Z (antigravity swarm):** All 4 `qou-19tn` (`sdx8` slice 3) PRs (`#17541`, `#17568`, `#17579`, `#17627`) are now **MERGED** onto `origin/main`! Releasing claim (`in-progress -> todo`) for any remaining slow/blocked slice-3 tail.

## 2026-12-29 tracker hygiene (qou-w3yy)
Re-pointed `parent` from task `qou-sdx8` to nearest legal ancestor `qou-sdx0` (`task` cannot have a `task` parent).
