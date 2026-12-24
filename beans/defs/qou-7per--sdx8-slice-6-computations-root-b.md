---
# qou-7per
$schema: bean/1.0.0
title: 'sdx8 slice 6/8: exact roots, fits and identifications in computations root B (34 files)'
status: completed
type: task
priority: normal
tags:
    - nonexact-compute
    - strangler
    - stabilization
created_at: 2026-12-22T17:40:00Z
updated_at: 2026-12-22T19:40:00Z
parent: qou-sdx8
---

Slice 6 of qou-sdx8, carved 2026-12-22 by measuring `python3 scripts/nonexact-compute-audit.py --json` on main 63191e01e9 (clusters rootfind, fit, identify only). This slice: 34 files, rootfind 15, fit 17, identify 19.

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
- `computations/meson_habiro_c3_pslq_search.py`: identify 3
- `computations/mn_standard_channel_correction.py`: identify 1
- `computations/mp_habiro_c4_keystone_probe.py`: rootfind 2
- `computations/mp_residual_exotic_basis_pslq.py`: identify 1
- `computations/n_sym_numerical_anchor.py`: identify 1
- `computations/nv_pslq_extended_basis.py`: identify 1
- `computations/ocneanu_54ppb_residual_exploration.py`: identify 1
- `computations/parabolic_cylinder_channel_mixing_probe.py`: rootfind 1
- `computations/path_b_open_questions.py`: fit 1
- `computations/proton_error_anatomy_1ppb.py`: identify 2
- `computations/q0_figure_eight_phase_derivation.py`: rootfind 2
- `computations/q_beta_complex_q_test1_phaseA.py`: rootfind 2
- `computations/q_beta_complex_q_test1_phaseA_v2.py`: rootfind 1
- `computations/q_pochhammer_seed.py`: rootfind 1
- `computations/qns_crow_efolds_probe.py`: rootfind 1
- `computations/qpochhammer_newton_seed_basin_probe.py`: rootfind 5
- `computations/sdp_cross_channel.py`: fit 3
- `computations/sdp_moment_lift.py`: fit 2
- `computations/sigma_all_symbolic_decay.py`: fit 1
- `computations/snappy_cusp_seeding.py`: fit 1
- `computations/sublemma_2_1_A_operator_extract_h12_nn.py`: fit 1
- `computations/sublemma_2_1_A_operator_extract_h12_nn_streamed.py`: fit 1
- `computations/sublemma_2_1_A_operator_extract_h9.py`: fit 1
- `computations/tier_0_atlas_pslq_check.py`: identify 2
- `computations/tier_1_hyperbolic_3braid_pslq.py`: identify 2
- `computations/tier_2_higher_bridge_pslq.py`: identify 2
- `computations/tier_2_hyperbolic_bridge3_pslq.py`: identify 2
- `computations/torus_knot_markov_trace_generalized.py`: fit 1
- `computations/whitehead_c0_tower.py`: fit 1
- `computations/whitehead_c0_tower_hi.py`: fit 1
- `computations/whitehead_c_sigma.py`: fit 1
- `computations/whitehead_p_extend.py`: fit 1
- `computations/whitehead_saddle.py`: fit 1
- `computations/yekutieli_borromean_h2_extraction.py`: identify 1

## 2026-12-22 18:20Z claimed for thread "Make the conjecture carriers honest statements"
That thread cannot write to the bean store, so the lattice-stiffness thread set this claim on its behalf (coordinator assignment, 17:33Z). Close this bean when that thread's PR for the slice merges.

- 2026-12-22 17:52Z: PR #17451 (head ae47d76d37) is with the steward. Per the carriers thread, no committed witness value moves (q-pochhammer-seed lists the same six roots, with one conjugate pair in swapped order). Stale on main, not from this PR: computations/mp-habiro-c4-keystone-probe.witness.json. Re-running main's script gives proton_pin 0.000541904472922373… against the committed 0.000541901158935659… (relative 6.1e-6), and q_0_muon_pin moves at 1e-18. The witness is left as committed (witness sweep, qou-5glq).

- 2026-12-22 19:40Z: closed. PR #17451 merged at 19:36Z (head ae47d76d37). No committed witness value moved, per the carriers thread. The stale mp-habiro-c4-keystone witness noted above is left for the witness sweep.
