---
# qou-k455
$schema: bean/1.0.0
title: 'sdx8 slice 4/8: exact roots, fits and identifications in probes subfolders (53 files)'
status: completed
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

Slice 4 of qou-sdx8, carved 2026-12-22 by measuring `python3 scripts/nonexact-compute-audit.py --json` on main 63191e01e9 (clusters rootfind, fit, identify only). This slice: 53 files, rootfind 42, fit 41, identify 6.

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
- `computations/probes/binding_error_anatomy/binding_error_anatomy_probe.py`: fit 3
- `computations/probes/electron_weight/electron_mass_chart_weight_probe.py`: rootfind 1
- `computations/probes/energy_bridge/log_uniqueness_inputs.py`: identify 1
- `computations/probes/energy_scale_bridge/orientation_probe.py`: rootfind 1
- `computations/probes/error_attribution/error_attribution_probe.py`: fit 4
- `computations/probes/facet-q-spiral/sqrt3_probe_fixcheck.py`: identify 1
- `computations/probes/facet-q-spiral/sqrt3_threshold_probe.py`: identify 2
- `computations/probes/gap2_mtau_hyperbolic_census_torsion/gap2_mtau_hyperbolic_census_torsion_probe.py`: rootfind 2
- `computations/probes/gap3_ngen3_bring_prym_riemann_roch/gap3_ngen3_bring_prym_riemann_roch_probe.py`: rootfind 1
- `computations/probes/gg_four_strand/gg_four_strand_pure_long_q0_probe.py`: rootfind 1
- `computations/probes/icosahedral_volume/frames.py`: fit 1
- `computations/probes/junction_word_long_search/analyse.py`: identify 2
- `computations/probes/light_hadron_error_budget/light_hadron_error_budget_probe.py`: rootfind 5
- `computations/probes/light_nuclei_saturation_budget/addendum_c_probe.py`: fit 2
- `computations/probes/light_nuclei_saturation_budget/cellpair_quartet_probe.py`: fit 2
- `computations/probes/light_nuclei_saturation_budget/saturated_quartet_probe.py`: fit 2
- `computations/probes/light_nuclei_saturation_budget/saturation_budget_probe.py`: fit 2
- `computations/probes/mn_own_identity/mn_d2_vs_quark_mass_probe.py`: rootfind 1
- `computations/probes/mn_own_identity/mn_vertex_eigenvalue_h6_probe.py`: rootfind 1
- `computations/probes/mtower/f10n_guess.py`: rootfind 2
- `computations/probes/mtower/f12f_guess.py`: rootfind 2
- `computations/probes/mtower/f12f_stokes_slopes_probe.py`: rootfind 2
- `computations/probes/mtower/f12j_pexp_probe.py`: rootfind 1
- `computations/probes/mtower/f3c_isoradial_ladder_probe.py`: rootfind 2
- `computations/probes/nucleon_photon_colour_weights/colour_weights_np_probe.py`: rootfind 2
- `computations/probes/ohara_link_energy/multistart/ms_analyse.py`: fit 1
- `computations/probes/ohara_link_energy/ohara_lib.py`: fit 1
- `computations/probes/oscillator_ladder/oscillator_ladder_probe.py`: rootfind 2
- `computations/probes/photon_jet_spectral/borromean_extra_factorisations_probe.py`: rootfind 1
- `computations/probes/photon_weights_forced/exact_elimination_probe.py`: rootfind 4
- `computations/probes/photon_weights_forced/six_weight_factorisations_probe.py`: rootfind 1
- `computations/probes/port_cap_channel_weighted/classical_arms_probe.py`: fit 4
- `computations/probes/port_cap_channel_weighted/hybrid_cap_probe.py`: fit 2
- `computations/probes/proton_d_trace_normaliser/proton_d_trace_normaliser_probe.py`: rootfind 1
- `computations/probes/proton_q3_normaliser/proton_q3_normaliser_probe.py`: rootfind 1
- `computations/probes/proton_q3_photon_factorisation/electron_three_photon_krawczyk.py`: rootfind 1
- `computations/probes/proton_q3_photon_factorisation/electron_three_photon_probe.py`: rootfind 1
- `computations/probes/q_tetra_fcc_deficit/q_tetra_fcc_deficit_probe.py`: rootfind 1
- `computations/probes/qbeta_lepton_strand/qbeta_lepton_strand_probe.py`: rootfind 1
- `computations/probes/shell_coulomb_attribution/dirac_point_probe.py`: fit 1
- `computations/probes/shell_coulomb_attribution/folded_yukawa_probe.py`: fit 3
- `computations/probes/shell_coulomb_attribution/kruppa_radius_probe.py`: fit 1
- `computations/probes/shell_coulomb_attribution/shell_coulomb_attribution_probe.py`: fit 2
- `computations/probes/shell_coulomb_attribution/square_well_probe.py`: fit 1
- `computations/probes/shell_coulomb_attribution/two_strand_range_probe.py`: fit 3
- `computations/probes/six_strand_photon_pair/six_strand_pair_probe.py`: rootfind 1
- `computations/probes/sm8w_bring_ngen3_ckm_tau/sm8w_bring_ngen3_ckm_tau_probe.py`: rootfind 1
- `computations/probes/spin_orbit_from_twist/_strutinsky_shared.py`: fit 1
- `computations/probes/spin_orbit_from_twist/spin_orbit_from_twist_probe.py`: fit 1
- `computations/probes/sprt_exact_optimal_partition/sprt_exact_optimal_partition.py`: fit 2
- `computations/probes/strong_deficit_port_cap/strong_deficit_port_cap_probe.py`: fit 2
- `computations/probes/w10_continuum_ecat_intranuc_em/w10_continuum_ecat_intranuc_em_probe.py`: rootfind 1
- `computations/probes/weaving_kashaev_root_of_unity/unit_eigen_part_probe.py`: rootfind 1

## 2026-12-22 claimed by the Bohr thread (https://claude.ai/code/session_01Qmmkt4sgoMU66tAbhNUM3z), branch claude/sdx8-k455-probes-subfolders. Slice 3 (19tn) was already held by Antigravity.

## 2026-12-22 batch 1 (PR #17470, issue #17469, head c2cf40f2ff9)
Drained 40 (file, cluster) counts across 22 files with no value moves. The 4 measured-target root finds (light_hadron_error_budget, electron_mass_chart_weight) now carry measured-inverse labels. 18 files are excluded with reasons: 11 diagnostic AME regressions, 3 trivial selections, 4 numerical-identification searches. Left for batch 2, 31 files: polynomial and transcendental root finds (gap2_mtau, gap3_ngen3, gg_four_strand, light_hadron line 183 and polyroots, mn_*, mtower/*, colour_weights_np, oscillator_ladder, photon_jet_spectral, photon_weights_forced/*, proton_*_normaliser, proton_q3_photon_factorisation/*, q_tetra_fcc_deficit, qbeta_lepton_strand, six_strand_pair, sm8w_bring, w10_continuum, weaving_kashaev, energy_scale_bridge/orientation), plus the float LP/MILP probes (light_nuclei_saturation_budget x4, port_cap_channel_weighted x2, sprt_exact_optimal_partition), which need exact certificates or reasoned exclusions.

## 2026-12-22 batch 2a (PR 17512)
Exact roots in oscillator_ladder, sm8w 5_2 cubic, light_hadron Form B (schwinger_branch). No value moves. Found: light_hadron_error_budget_probe.py fails on main at its Q_beta assertion (line 163), unrelated to this slice. Remaining: the other 28 files listed in the batch-1 note.

## 2026-12-22 batches 2b and 2c (PR 17512, head 24ed10dd983)
Closed-form Klein scale (q_tetra_fcc_deficit), exact census roots (gap2), reasoned exclusion for the j-inversion (gap3), exact eliminant roots (photon_weights_forced exact_elimination). No value moves. Still to do: gg_four_strand and qbeta_lepton_strand charpoly fallbacks (real coefficients at q0), mtower, colour_weights, borromean_extra, six_strand_pair, w10, weaving_kashaev, energy_scale_bridge, six_weight, proton normalisers, proton_q3 krawczyk and probe, mn_d2 and mn_vertex, and the float LP and MILP probes.

## 2026-12-22 18:5xZ the drum thread (session_01Qmmkt5LeXbk4ouGh7HoCAR) takes the rest
The Bohr thread has handed it over. Batch 3 is on branch claude/sdx8-k455-batch3, stacked on PR 17512 (5881a9b05cf). It covers the 49 files still counted there.

## Closed 2026-12-22

Done. Every file in this slice is now exact, certified, labelled measured-inverse, or excluded with a reason. Landed on main via combined PR litlfred/qou#17572 (merged 2026-12-22T19:36Z; head e4fc2e6b511), which also carried #17481 and #17553. Gates at that head: exactness audit green (0 new, 0 grown), strangler clean, KG PASS, paper preflight pass.
