---
# qou-k455
$schema: bean/1.0.0
title: 'sdx8 slice 4/8: exact roots, fits and identifications in probes subfolders (53 files)'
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
