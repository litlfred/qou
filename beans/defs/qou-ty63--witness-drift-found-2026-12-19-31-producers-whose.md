---
# qou-ty63
title: 'Witness drift found 2026-12-19: 31 producers whose re-run on main changes their witness'
status: in-progress
type: task
priority: normal
created_at: 2026-12-19T12:54:01Z
updated_at: 2026-12-19T12:54:25Z
parent: qou-5vkl
---

Found while re-running 81 producers for the q5pf electron-mass batch (PR #15771, commit 7821049c34). That change does not move any value: m_e is identical. These 31 witnesses were restored unchanged, because re-running their producer on main (at 888d3128de) changes them for other reasons. Every move below is drift between the committed witness and what its producer computes today. Owners: decide whether to regenerate, and whether the move is expected.

Method: copy the witness, re-run the producer (240 s cap, PYTHONPATH=computations:computations/substrate, from its own directory), then compare. A field counts as moved when its relative change is above 1e-9.

Notes:
- A "1e-72 → 0" entry is tail noise on a zero value, not a real move.
- gg-binding-mass-chart E0 4.2275 → 4.5450 matches the ruled-base E0 change on main.

### A. Values moved on re-run (unexplained drift)

| witness | producer | fields moved >1e-9 | largest move | dps change |
|---|---|---|---|---|
| `ocneanu-12-em-correction-candidate.witness.json` | `ocneanu_12_em_correction_candidate.py` | 5 | `/assertions[2]/computed` 1.167576411e-10 → 0.0 (rel 1.0) | 70→50 |
| `option-e-deuteron-delta-lambda-probe-v2.witness.json` | `option_e_deuteron_delta_lambda_probe_v2.py` | 6 | `/results[0]/per_partition_terms[3]/term` -7.909219283e-72 → 0.0 (rel 1.0) |  |
| `option-e-kl-betti-contributive-deuteron.witness.json` | `option_e_kl_betti_contributive_deuteron.py` | 6 | `/data/per_partition[1]/chi` 2.155255181 → -0.3382626407 (rel 1.16) |  |
| `option-e-v8-hecke-involution-isospin-mirror.witness.json` | `option_e_v8_hecke_involution_isospin_mirror.py` | 6 | `/best_mirror_err` -75.4752325 → -36.79982067 (rel 0.512) |  |
| `probe-full-theta-binding.witness.json` | `probe_full_theta_binding.py` | 4 | `/data/components/abs/global_scale` 57.17152963 → 289.80301 (rel 4.07) |  |
| `probe-sparse-interface-magnitude-the3-prune.witness.json` | `probe_sparse_interface_magnitude_the3_prune.py` | 6 | `/data/by_partition[3]/He3_abs_share` 1.1175815e-71 → 0.0 (rel 1.0) |  |
| `probe-theta-carry-binding.witness.json` | `probe_theta_carry_binding.py` | 5 | `/data/per_atom/3He/B_mu0_MeV` 0.0 → 0.01601382232 (rel 1.6e+298) |  |
| `probes/beta-stability-line.witness.json` | `probes/beta_stability_line_probe.py` | 6 | `/data/beta_plus_side` 0.5377741673 → 0.3338748985 (rel 0.379) |  |
| `probes/gg_binding_mass_chart/gg-binding-mass-chart.witness.json` | `probes/gg_binding_mass_chart/gg_binding_mass_chart_probe.py` | 5 | `/data/E0_MeV` 4.227483356 → 4.545031763 (rel 0.0751) | 70→50 |
| `probes/log-z-is-an-entropy-not-an-action-probe.witness.json` | `probes/log_z_is_an_entropy_not_an_action_probe.py` | 0 | /assertions[4]/source 'near_matches_5pct from computations/landauer-crossing-energ 'near_matches_5pct from computati | 70→40 |
| `probes/ring-mass-alpha-beta.witness.json` | `probes/ring_mass_alpha_beta_probe.py` | 6 | `/data/alpha_stable_side` 0.01274900398 → 0.01832669323 (rel 0.438) |  |
| `qbeta/qbeta-e0-is-derived.witness.json` | `qbeta/qbeta_e0_is_derived_probe.py` | 0 | /assertions[0]/note "q(q-1) is c_q^-2 . hbar_q^-1 -- a product of two constants  'q(q-1) is c_q^-2 . hbar_q^-1 -- a  |  |

### B. Only the recorded compute dps changed (script sets a lower dps than the witness records)

| witness | producer | change |
|---|---|---|
| `deltalambda/deuteron-wall-qborel-resummation.witness.json` | `deltalambda/deuteron_wall_qborel_resummation_probe.py` | compute dps 70→60 |
| `ocneanu-12-alt-knot-geometries.witness.json` | `ocneanu_12_alt_knot_geometries.py` | compute dps 70→60 |
| `ocneanu-12-bring-zero-mode-variants.witness.json` | `ocneanu_12_bring_zero_mode_variants.py` | compute dps 70→60 |
| `ocneanu-12-qdeformation-discriminator.witness.json` | `ocneanu_12_qdeformation_discriminator.py` | compute dps 70→50 |
| `probes/a3-vol-is-pseudovolume-not-convention.witness.json` | `probes/a3_vol_is_pseudovolume_not_convention_probe.py` | compute dps 70→50 |
| `probes/alpha-residual-gb-jet-bodyorder-probe.witness.json` | `probes/alpha_residual_gb_jet_bodyorder_probe.py` | compute dps 70→40 |
| `probes/e0-convention-ladder-probe.witness.json` | `probes/e0_convention_ladder_probe.py` | compute dps 70→40 |
| `probes/extensive-term-energy-scale-reconciliation-probe.witness.json` | `probes/extensive_term_energy_scale_reconciliation_probe.py` | compute dps 70→40 |
| `probes/markov-normalisation-convention-span-probe.witness.json` | `probes/markov_normalisation_convention_span_probe.py` | compute dps 70→40 |
| `q-dirac-linking-weight-extended-50dps.witness.json` | `q_dirac_linking_weight_extended_50dps.py` | compute dps 70→50 |
| `yekutieli-half-h2-observable-hunt.witness.json` | `yekutieli_half_h2_observable_hunt.py` | compute dps 70→60 |

### C. Producer exits non-zero on main

| witness | producer | exit |
|---|---|---|
| `deltalambda/c-knot-cancellation-conditioning.witness.json` | `deltalambda/c_knot_cancellation_conditioning_probe.py` | exit 1 |
| `probes/composite-beta-sign-decomposition.witness.json` | `probes/composite_beta_sign_decomposition_probe.py` | exit 1 |
| `probes/coulomb_cell_radius_routes/coulomb-cell-radius-routes.witness.json` | `probes/coulomb_cell_radius_routes/coulomb_cell_radius_routes_probe.py` | exit 1 |
| `probes/extensive-counter-family-probe.witness.json` | `probes/extensive_counter_family_probe.py` | exit 1 |
| `probes/isospin-twist-term.witness.json` | `probes/isospin_twist_term_probe.py` | exit 1 |
| `probes/isospin-twist-writhe-scaling.witness.json` | `probes/isospin_twist_writhe_scaling_probe.py` | exit 1 |
| `probes/isospin-weight-multiplicity.witness.json` | `probes/isospin_weight_multiplicity_probe.py` | exit 1 |
| `qbeta/qbeta-extensivity-is-the-failure.witness.json` | `qbeta/qbeta_extensivity_is_the_failure_probe.py` | exit 1 |
