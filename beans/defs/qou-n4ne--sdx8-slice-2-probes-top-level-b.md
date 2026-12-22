---
# qou-n4ne
$schema: bean/1.0.0
title: 'sdx8 slice 2/8: exact roots, fits and identifications in probes top-level B (54 files)'
status: completed
type: task
priority: normal
tags:
    - nonexact-compute
    - strangler
    - stabilization
created_at: 2026-12-22T17:40:00Z
updated_at: 2026-12-22T17:30:19Z
parent: qou-sdx8
---

Slice 2 of qou-sdx8, carved 2026-12-22 by measuring `python3 scripts/nonexact-compute-audit.py --json` on main 63191e01e9 (clusters rootfind, fit, identify only). This slice: 54 files, rootfind 139, fit 14, identify 14.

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
- `computations/probes/leray_dss_logphase_search.py`: rootfind 11
- `computations/probes/metallic_ladder_regime_test_probe.py`: fit 2
- `computations/probes/metallic_silver_coincidence_weighting_probe.py`: rootfind 5
- `computations/probes/mn_dpn_xq_habiro_element_probe.py`: identify 2
- `computations/probes/morita_ramanujan_qairy_connection_probe.py`: rootfind 1
- `computations/probes/muon_pin_lepton_ladder_rederivation_probe.py`: rootfind 1
- `computations/probes/neutrino_unknot_sweedler_lift_probe.py`: rootfind 1
- `computations/probes/nfold_ip_coupling_duality_gap_probe.py`: fit 5
- `computations/probes/normalised_law_residual_shape_probe.py`: fit 3
- `computations/probes/nsym_anchor_decomposition_probe.py`: rootfind 2
- `computations/probes/nucleon_pair_window_q_scan_probe.py`: rootfind 3
- `computations/probes/nz_gluing_from_braid_monodromy_probe.py`: rootfind 1
- `computations/probes/one_loop_ambiguity_group_probe.py`: rootfind 1
- `computations/probes/ontological_transcription_counting_tower_probe.py`: rootfind 1
- `computations/probes/per_channel_wenzl_level.py`: rootfind 1
- `computations/probes/pn_averaging_weight_is_derived_probe.py`: rootfind 1
- `computations/probes/positive_sector_operator_selection_probe.py`: fit 2
- `computations/probes/positive_sector_q_stability_probe.py`: fit 2
- `computations/probes/probe_mup_dressing_attribution.py`: rootfind 3
- `computations/probes/probe_mup_dressing_vs_even_kernel.py`: rootfind 1
- `computations/probes/probe_trace_convention_production_impact.py`: rootfind 2
- `computations/probes/proton_twelve_origin_probe.py`: rootfind 1
- `computations/probes/q0_roundtrip_exactness_probe.py`: rootfind 1
- `computations/probes/qbeta_5two_enhanced_dilog_probe.py`: rootfind 1
- `computations/probes/qbeta_5two_gbar_pole_ladder_probe.py`: rootfind 1
- `computations/probes/qbeta_5two_legacy_provenance_narrowing_probe.py`: rootfind 2
- `computations/probes/qbeta_5two_median_borel_resummation_probe.py`: rootfind 1
- `computations/probes/qbeta_5two_one_instanton_nodd_probe.py`: rootfind 1
- `computations/probes/qbeta_5two_quantum_volume_probe.py`: rootfind 1
- `computations/probes/qbeta_5two_route16_discriminant_vanishes_probe.py`: rootfind 4
- `computations/probes/qbeta_5two_route17_symmetric_transport_probe.py`: rootfind 2
- `computations/probes/qbeta_5two_route18_watson_classical_probe.py`: rootfind 2
- `computations/probes/qbeta_5two_route19_transport_repaired_probe.py`: rootfind 3
- `computations/probes/qbeta_5two_route20_cut_avoidance_probe.py`: rootfind 2
- `computations/probes/qbeta_5two_route21_cut_avoidance_proved_probe.py`: rootfind 8
- `computations/probes/qbeta_5two_route22_deformed_saddle_probe.py`: rootfind 2
- `computations/probes/qbeta_5two_route24_integral_evaluation_probe.py`: rootfind 3, identify 5
- `computations/probes/qbeta_5two_route25_rogers_trace_probe.py`: rootfind 2, identify 7
- `computations/probes/qbeta_5two_route26_ift_hypothesis_probe.py`: rootfind 3
- `computations/probes/qbeta_5two_route27_branch_by_argument_probe.py`: rootfind 2
- `computations/probes/qbeta_5two_route28_arg_sector_probe.py`: rootfind 4
- `computations/probes/qbeta_5two_route29_root_structure_probe.py`: rootfind 4
- `computations/probes/qbeta_5two_route30_envelope_wiring_probe.py`: rootfind 2
- `computations/probes/qbeta_5two_route31_transport_total_probe.py`: rootfind 4
- `computations/probes/qbeta_5two_route32_levelseven_bridge_probe.py`: rootfind 6
- `computations/probes/qbeta_5two_route33_extend_identification_probe.py`: rootfind 2
- `computations/probes/qbeta_5two_route34_landen_closed_probe.py`: rootfind 2
- `computations/probes/qbeta_5two_route35_inversion_shape_probe.py`: rootfind 2
- `computations/probes/qbeta_5two_route36_vside_nonvacuity_probe.py`: rootfind 17
- `computations/probes/qbeta_5two_route37_re_li2_across_cut_probe.py`: rootfind 3
- `computations/probes/qbeta_5two_route38_hej_pair_wrap_probe.py`: rootfind 3
- `computations/probes/qbeta_5two_route39_collision_unique_probe.py`: rootfind 5
- `computations/probes/qbeta_5two_route40_distribution_factors_probe.py`: rootfind 5
- `computations/probes/qbeta_5two_route41_ladder_rank_probe.py`: rootfind 3


- 2026-12-22 17:35Z claimed by the drum thread (session_01Qmmkt5LeXbk4ouGh7HoCAR), branch claude/sdx8-n4ne-probes-b.

## 2026-12-22 drum thread: done on branch claude/sdx8-n4ne-probes-b (commit 8764babbd1c)
All 54 files are at zero for rootfind/fit/identify, or excluded with a reason. `nonexact-compute-audit.py --check` is green and the baseline is rebaselined (a drain only).

- **New helper:** `exact_algebraic.certified_poly_roots` certifies roots with Braess–Hadeler inclusion discs.
- **Integer-polynomial roots** are now exact, via `real_root_in`.
- **Closed forms:** per_channel level_of, the proton_twelve q0, and the Kashaev N (Lambert W).
- **CODATA pins** are marked `# measured-inverse:`.
- **PSLQ** results are labelled numerical, not proved.
- **15 files** are excluded with reasons: transcendental solves, LP and least-squares probes, and predicate bisections.

**Values that moved.** All 44 changed probes were rerun against main 599fcbdcc0. Printed output is identical. These witness diagnostics moved; no block or work item cites them:
- route36 G2 `real_roots_where_naive_Im_test_would_misattribute`: 2 → 0, and `worst_spurious_Im_magnitude`: 2.59e-86 → 0. Certified real roots are exactly real, so the polyroots artefact this gate measured is gone.
- route36 G11 `cross_check_agreement`: 5.68e-31 → 8.04e-87, because phi_0 is now exact (cos phi_0 is a root of 16c⁴−48c³+28c²+12c−31).
- route19 G1/G2 `max_dev_from_(minus_)log_x`: 7.59e-71 / 7.64e-71 → 1.55e-70 / 1.39e-70. This is round-off noise at dps 70, a relative move of about 1.

Not checked, because snappy is not in the container: one_loop_ambiguity_group_probe and nz_gluing fail on main too. In one_loop, plastic is now exact; nz_gluing is excluded and unchanged. proton_twelve fails on main as well (qou_substrate import); its q0 closed form agrees with findroot to 7e-42.

## Closed 2026-12-22

Done. Every file in this slice is now exact, certified, labelled measured-inverse, or excluded with a reason. Landed on main via combined PR litlfred/qou#17572 (merged 2026-12-22T19:36Z; head e4fc2e6b511), which also carried #17481 and #17553. Gates at that head: exactness audit green (0 new, 0 grown), strangler clean, KG PASS, paper preflight pass.
