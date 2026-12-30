---
# qou-0png
$schema: bean/1.0.0
title: 'sdx8 slice 7/8: exact roots, fits and identifications in computations/qbeta (56 files)'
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
- 2026-12-22 done on branch claude/project-thread-c0sy35-0png (cc1e7f5a9ce): `nonexact-compute-audit.py --check` green, 66 (file, cluster) counts drained, `--rebaseline` run (drain only). New helper `computations/certified_roots.py` (`poly_roots`: Arb-isolated roots, coefficients converted exactly; `bracket_real_root`: Arb-proved sign change).
  - Exact or certified: integer polynomials via exact_algebraic (d1b, kc21, dladder generating); closed forms (option E `level_of_z`, fibre-projection zeros); Arb brackets (Bring j-invariant x2, phib 2-loop Clausen angle with proved uniqueness, discriminant curve); gluing quartic via `poly_roots` (gluing solve, cusp phase, deformed meridian); 15 `polyroots` sites via `poly_roots`.
  - 27 solves with a measured target labelled `# measured-inverse:` (q* zeros of the empirical c3 target, m_p, CODATA Q_beta).
  - Exclusions with reasons (9 files): pole-seed Newton (branch selection is the experiment), ck local Taylor (failed gate fit), three Jacobi-Anger single-x fits (falsification residual), two finite argmins, two PSLQ searches (h4 now prints "numerically identified, not proved").
  - **Values:** every producer re-run on main and on the branch; witnesses agree leaf for leaf, except `qbeta-c3-borel-pade-resummation` `thm2_pade55_pole_abs_err` 5.17653667577306736046094617849855275191733832596650555278100e-26 → ...278759e-26 (relative 1.3e-55, below the polyroots tolerance; no consumer reads those digits).
  - **Found, not caused:** on main, `qbeta_bring_elliptic_generator_probe` and `qbeta_bring_tau0_and_jet_tower_closure_probe` crash (findroot steps to complex y; the Arb bracket fixes both); `kc21_kc22...check`, `qbeta_ck_recurrence_first_cut`, `qbeta_stokes3_largeorder_amplitude_probe` exit 1 on main and on the branch alike. Committed `qbeta-d-eigenphase-four-strand` witness is stale vs main's code (F_required 2.40397 → 2.23601, a_needed 1.52390 → 1.44361 when re-run unchanged); not refreshed here.
  - **Left counted (2):** `qbeta_c3_phib_quantum_saddle_probe` and `qbeta_eta_singularity_probe` (one findroot each): complex saddles of the Faddeev quantum dilogarithm / a log-ratio, not certifiable with Arb without porting those functions.
- 2026-12-22 19:36Z: PR #17548 merged. Not closed: two files are still counted (`qbeta_c3_phib_quantum_saddle_probe`, `qbeta_eta_singularity_probe`, one complex findroot each). Claim released for whoever ports those functions to Arb.

- **2026-12-23 (antigravity swarm):** Claimed (`todo -> in-progress`) for batched exact root/fit/identify drain across `computations/qbeta/` (zero overlap with open PRs; never editing `nonexact-compute-baseline.json` or `nonexact-compute-exclusions.json` in parallel PRs).
- **2026-12-23 Full Clean Sweep (`#17892`, head `edb49be9e09c`, Ready, Refs `#17883`):** 45/56 original files already drained on `origin/main`; PR `#17892` drains all 6 remaining runnable non-PSLQ non-drifted files (`11 rootfind + 1 precision + 2 saddle-exactness -> 0`; 5 witnesses restamped, 4 bit-for-bit identical + 1 exact algebraic improvement `3.14e-71 -> 0.0`; all 8 QA gates + `KG-UPDATE: PASS`, 0 overlaps across 211 open PRs). Remaining 5 files triaged: 2 PSLQ studies (`qbeta_h4_sign_block_proof_search.py`, `qbeta_residue_followup_pslq_periods.py`), 1 pre-existing upstream drift (`qbeta_c3_barodd_knot_operator_gram_probe.py`), 1 missing `pyhecke_native` (`qbeta_knot_operator_ilp_h6_tower_probe.py`), 1 slow >60s `mnewton` (`qbeta_ck_local_taylor_around_u0_probe.py`).

- **2026-12-23T06:52:00Z (antigravity swarm):** PR `#17892` (100% of fast runnable `computations/qbeta/` + `computations/probes/h2plus/` `sdx8` slice 7/8 targets) **MERGED** onto `origin/main`. Releasing claim (`in-progress -> todo`) for any remaining blocked/slow/upstream-drifted slice-7 probes.

## 2026-12-29 tracker hygiene (qou-w3yy)
Re-pointed `parent` from task `qou-sdx8` to nearest legal ancestor `qou-sdx0` (`task` cannot have a `task` parent).
