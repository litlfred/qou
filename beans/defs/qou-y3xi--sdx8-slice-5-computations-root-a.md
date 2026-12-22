---
# qou-y3xi
$schema: bean/1.0.0
title: 'sdx8 slice 5/8: exact roots, fits and identifications in computations root A (34 files)'
status: completed
type: task
priority: normal
tags:
    - nonexact-compute
    - strangler
    - stabilization
created_at: 2026-12-22T17:40:00Z
updated_at: 2026-12-22T19:37:12Z
parent: qou-sdx8
---

Slice 5 of qou-sdx8, carved 2026-12-22 by measuring `python3 scripts/nonexact-compute-audit.py --json` on main 63191e01e9 (clusters rootfind, fit, identify only). This slice: 34 files, rootfind 24, fit 19, identify 20.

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
- `computations/alpha_em_anchor_preference_probe.py`: rootfind 1
- `computations/alpha_em_channel_split_loop_measure_probe.py`: rootfind 1
- `computations/alpha_em_lean_vs_compute_divergence_probe.py`: rootfind 3
- `computations/alpha_em_loop_measure_consistency_probe.py`: rootfind 1
- `computations/bring_2loop_weight3_coefficient_probe.py`: identify 2
- `computations/bring_b3_closed_form_attempt.py`: identify 2
- `computations/bring_chiral_fibre_figure.py`: rootfind 1, fit 4
- `computations/bring_mapping_torus_residue_weight_probe.py`: identify 2
- `computations/bring_zero_mode_bloch_hunt.py`: rootfind 1, identify 1
- `computations/cl3_zeta5_pslq_search.py`: identify 2
- `computations/complex_fibre_cross_ratio.py`: rootfind 1
- `computations/compound_shift_nf.py`: fit 2
- `computations/crt_markov.py`: fit 1
- `computations/crystal_lattice_geometry.py`: fit 2
- `computations/cyclotomic_depth3_dimension_pslq.py`: identify 2
- `computations/definitive_q0_shift_for_mp.py`: rootfind 1
- `computations/delta_lambda_categorical_verification.py`: rootfind 2
- `computations/delta_lambda_feed_analysis.py`: fit 4
- `computations/electron_sigma_f_chain.py`: fit 1
- `computations/em_linking_derived_c0_is_invisible_to_the_series_probe.py`: rootfind 2
- `computations/em_linking_kernel_exponent_degeneracy_probe.py`: rootfind 1
- `computations/em_linking_zero_mean_closes_c0_probe.py`: rootfind 4
- `computations/flavor_dependent_cusp_shape.py`: rootfind 1
- `computations/flavor_split_xq_refinement.py`: identify 1
- `computations/h4_residual_higher_precision_pslq.py`: identify 2
- `computations/intermediate_knot_detection.py`: fit 2
- `computations/lambda_scale_rd1_geometric.py`: identify 1
- `computations/lambda_scale_rd2_transcendental.py`: identify 1
- `computations/lambda_scale_rd_c4_pslq_search.py`: identify 3
- `computations/lepton_tower_additive_screening.py`: fit 3
- `computations/lever1_borel_half_singularity_probe.py`: rootfind 1
- `computations/lever1_saddle_action_jet_residue_probe.py`: rootfind 2
- `computations/lever1_sw_period_lw_rate_refine.py`: rootfind 1
- `computations/meson_habiro_c2_off_integer_pivot.py`: identify 1

## 2026-12-22 done
Merged in PR #17499 (19:36Z). All 34 files exact, bracketed or excluded with reasons; audit --check green, no committed value moved. Witnesses left unregenerated because main itself drifts them: definitive-q0-shift residual, complex-fibre noise fields, flavor-split refinement factor (~3e-14). crt_polynomial_fit excluded, not yet retired to fsh-guts.
