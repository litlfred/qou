---
# qou-o3rw
$schema: bean/1.0.0
title: 'sdx8 slice 8/8: exact roots, fits and identifications in other folders (deltalambda, alpha, docs/audits/scripts, …) (43 files)'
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

Slice 8 of qou-sdx8, carved 2026-12-22 by measuring `python3 scripts/nonexact-compute-audit.py --json` on main 63191e01e9 (clusters rootfind, fit, identify only). This slice: 43 files, rootfind 35, fit 24, identify 19.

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
- `computations/a_operator/A_operator_extract_at_level.py`: fit 1
- `computations/a_operator/A_operator_extract_general.py`: fit 1
- `computations/a_operator/A_operator_extract_kron.py`: fit 2
- `computations/alpha/alpha_em_4pi_b4_pslq.py`: identify 1
- `computations/alpha/alpha_em_4pi_bring_cm_modular_pslq.py`: identify 1
- `computations/alpha/alpha_em_4pi_q_hyperbolic_b3_pslq.py`: identify 1
- `computations/alpha/alpha_em_pslq_uniqueness.py`: identify 1
- `computations/alpha/alpha_em_two_loop_bloch_schwinger_probe.py`: rootfind 1
- `computations/alpha/bring_schwinger_normalization_derivation_probe.py`: rootfind 1
- `computations/alpha_em/alpha_em_b2_cm_weierstrass_scale_probe.py`: rootfind 2
- `computations/alpha_em/alpha_em_period_qdeformation_probe.py`: rootfind 1
- `computations/audits/chunk_s_li3_zeta5.py`: identify 7
- `computations/deltalambda/deltalambda_bareven_b4_magnitude_probe.py`: rootfind 6
- `computations/deltalambda/deuteron_wall_qborel_resummation_probe.py`: rootfind 2
- `computations/deltalambda/magnus_omega2_markov_window_scan_probe.py`: rootfind 1
- `computations/deltalambda/magnus_tr_decay_kerov_olshanski_probe.py`: fit 1
- `computations/deltalambda/rev_exact_maximiser_small_n_probe.py`: fit 9
- `computations/deltalambda/s5so3_geometric_wlambda_a4_helium_probe.py`: fit 3
- `computations/deltalambda/threerow_isospin_parity_probe.py`: rootfind 1
- `computations/deltalambda/threerow_n12_isospin_control.py`: rootfind 1
- `computations/deltalambda/threerow_qcross_trend_probe.py`: rootfind 1
- `computations/deltalambda/wlambda_covariance_qinv_series_coefficients.py`: rootfind 1
- `computations/figures/braid_closures/draw_braids.py`: fit 1
- `computations/habiro/habiro_coefficients_interpolate.py`: fit 1
- `computations/habiro/habiro_neutron_cross_check.py`: identify 1
- `computations/habiro/habiro_sub_ppm_third_factor.py`: identify 1
- `computations/knots/five_two_volume_chord_reduction_probe.py`: rootfind 3
- `computations/meson/determinacy_filter_calibration_probe.py`: fit 3
- `computations/meson/deuteron_negative_occupation_locality_probe.py`: fit 2
- `computations/mesons/meson_kaon_pion_derivation_probe.py`: rootfind 3
- `computations/ptolemy/ptolemy_duality_hermitian_form.py`: rootfind 1
- `computations/ptolemy/test_guard_rejects_spurious.py`: rootfind 1
- `computations/substrate/lever1_color_eq_lambda_sw_rapidity.py`: rootfind 1
- `computations/substrate/z2bn_tau_derivation_probe.py`: rootfind 1
- `docs/audits/scripts/c4_mu_p_tension_pin_dependence_probe.py`: rootfind 3
- `docs/audits/scripts/qbeta_action_qsqrt3_saddle_probe.py`: identify 1
- `docs/audits/scripts/qbeta_borel_pade_action.py`: rootfind 1
- `docs/audits/scripts/qbeta_hopf_cubic_complex_roots.py`: rootfind 1
- `docs/audits/scripts/qbeta_ohtsuki_deformed_meridian_rungs.py`: rootfind 1
- `docs/audits/scripts/qbeta_ohtsuki_higher_rungs.py`: identify 1
- `docs/audits/scripts/qbeta_ohtsuki_kappa1_extract.py`: identify 3
- `docs/audits/scripts/qbeta_ohtsuki_kappa5_exact.py`: identify 1
- `tools/pyhecke/python/pyhecke/regime_scanner.py`: rootfind 1

_2026-12-22T17:45:49Z_ — Claimed by Antigravity swarm (Wave 1, Worker 4 — branch antigravity/sdx8-slice8-batch1-2026-12-22).

_2026-12-22T18:28:27Z_ — Batch 1 READY PR #17528 (issue #17527, head `dcf5655f2359`, 8 probes / 12 call sites -> 0, all 6 witnesses 100% identical to main, KG-UPDATE PASS). Ready for merge manager.

_2026-12-22T18:41:13Z_ — Batch 2 READY PR #17543 (Refs #17527, head `ddafae4b137b`, 10 probes / 25 call sites -> 0; cumulative 18/43 files drained, 37 call sites eliminated, KG-UPDATE PASS). Rolling into Batch 3.

_2026-12-22T19:00:35Z_ — Batch 3 READY PR #17557 (Refs #17527, head `a5e9eedc73ee`, 8 probes / 9 call sites -> 0; cumulative 26/43 files drained, 46 call sites eliminated, KG-UPDATE PASS). Remaining 17 triaged (6 slow/ladder, 8 genuine PSLQ/study, 3 conv-D/measured-inverse). Rolling into Batch 4.

_2026-12-22T19:17:47Z_ — Batch 4 READY PR #17566 (Refs #17527, head `cdd412473410`, 2 probes / 8 rootfind call sites -> 0; cumulative **28/43 files drained, 54 call sites eliminated** across PRs #17528, #17543, #17557, #17566, KG-UPDATE PASS).
- Remaining 15 files triaged: 5 slow 10–21m ladders (`qbeta_ohtsuki_{kappa1_extract,higher_rungs,kappa5_exact,deformed_meridian_rungs}`, `wlambda_covariance_qinv_series_coefficients`), 8 genuine multi-term PSLQ/study files needing `exclusions.json`, 2 superseded/pre-existing conv-D (`A_operator_extract_at_level`, `alpha_em_period_qdeformation_probe`).

- **2026-12-23T09:01:00Z (antigravity swarm):** All 4 `qou-o3rw` (`sdx8` slice 8) PRs (`#17528`, `#17543`, `#17557`, `#17566`) are now **MERGED** onto `origin/main`! Releasing claim (`in-progress -> todo`) for any remaining slow/blocked slice-8 tail.

- **2026-12-23T10:05:00Z (antigravity swarm):** Post-merge Ready PR **`#18230`** (`Refs #17527`, branch `antigravity/sdx8-rootfind-identify-postmerge-2026-12-23`, head `ad9be74134a9`, `KG-UPDATE: PASS`, all 8 QA gates green, 0 overlaps across 163 open PRs): drained **6 probes / 18 non-exact sites** (`4 rootfind + 5 fit + 7 identify + 2 precision`; exact `CRootOf` via `exact_algebraic`, `certified_poly_roots`, Legendre CF certification, 5 proved Bernoulli B_3 & Dirichlet L(3, chi_5) identities; 3/3 witnesses value-identical).

- **2026-12-23T11:01:00Z (antigravity swarm):** Post-merge Ready PR **`#18256`** (`Refs #17527`, `Refs #12609`, branch `antigravity/sdx8-rootfind-identify-saddle-batch2-2026-12-23`, head `d1555d06931d`, `MERGEABLE/CLEAN`, `KG-UPDATE: PASS`, all 8 QA gates green, 0 overlaps across 177 open PRs): drained **19 non-exact hits** (`6 saddle-compute + 1 rootfind + 8 fit + 1 identify + 3 precision`) across 5 probes (`tetraplectic_nahm` `saddle-compute 6->0`, `which_functional` exact Kronecker LP `gap -> 0.0`, `wedderburn_sdp_extreme_point` spectral certificate, `qbeta_residue_followup_pslq_periods` Legendre CF, `regular_rep_modulus_spread` exact H_3(q) Wedderburn-Artin `1+1+2+2` error `6.5e-20 -> 2.3e-41` & `>120s -> 22.6s`). Exhausts 100% of fast/moderate genuinely drainable `rootfind`/`identify`/`fit`/`saddle-compute` targets.

## 2026-12-29 tracker hygiene (qou-w3yy)
Re-pointed `parent` from task `qou-sdx8` to nearest legal ancestor `qou-sdx0` (`task` cannot have a `task` parent).
