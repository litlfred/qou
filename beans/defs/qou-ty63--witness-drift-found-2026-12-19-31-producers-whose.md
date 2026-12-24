---
# qou-ty63
$schema: bean/1.0.0
title: 'Witness drift found 2026-12-19: 31 producers whose re-run on main changes their witness'
status: completed
type: task
priority: normal
created_at: 2026-12-19T12:54:01Z
updated_at: 2026-12-22T23:10:33Z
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

## Bisect results 2026-12-19 (thread "Drain witness and exact-arithmetic hygiene beans", PR 15771)

Method: swap each producer's upstream witnesses (or imported modules) to the version at each commit that changed them, re-run the current producer, and record the moving value.

### Value moves: every one is a deliberate upstream change whose downstream witness was never regenerated

| witness | moved by | what |
|---|---|---|
| probe-full-theta-binding | bfc4dc41b4 + 8e52020e64 (qou-k54t, 2026-09-07) | D/T/3He chi regenerated on the Borromean word: global_scale 57.17 -> 512.7; then 4He: -> 289.80 |
| probe-theta-carry-binding | same two commits | global scale 1695.6 -> 289.16; worst err 100% -> 260.6% |
| option-e-kl-betti-contributive-deuteron | bfc4dc41b4 (qou-k54t) | chi 2.1553 -> -0.3383 (sign change); NOT b23b96cdfe as first noted |
| option-e-v8-hecke-involution-isospin-mirror | bfc4dc41b4 (qou-k54t) | best_mirror_err -75.48 -> -36.80. Witness computedAt is 2026-08-23; 9af2885785 only re-routed AME fields |
| ocneanu-12-em-correction-candidate | 2271edfdc8 (qou-rbdi alpha truncation fix) | rel gap 0.008029251771 -> 0.008029251656. REGENERATED in 6ef4d277d0 (precision fix, dps 50 -> 70) |
| probes/beta-stability-line | c5ab039403 (12-02), 7462baabbb (12-05), ec9ff86bc1 (12-11) | beta_plus_side 662 -> 574 -> 398 -> 411 /1231 (0.538 -> 0.334): production mass-table changes |
| probes/ring-mass-alpha-beta | 3d48ea3c73 (owner card 2026-12-04, Coulomb cell c = q0^2) | B_4He_ruled_em 6.7426 -> 6.9048; old - new EM = 0.861467/0.699213 = 1.23205 = q0^2; alpha_stable_side 16 -> 23 /1255 |
| gg-binding-mass-chart | ruled E0 base change (already noted) | E0 4.227 -> 4.545 |

On the current Borromean word, probe-full-theta-binding's |dtheta.im| component lands D +11.9%, T -2.9%, 3He +5.4% with one fitted scale, and 4He -99.7%. A fitted scale, not a derivation.

### Failing producers

| producer | cause | status |
|---|---|---|
| extensive_counter_family_probe | local import shadowed module import (UnboundLocalError) | FIXED 640a5061d1, also dps 40 -> 70 |
| coulomb_cell_radius_routes_probe | R5 check multiplied the mirror ratio by q0^2, but the mirror producer already uses cell="q0sq" | FIXED c62618ce75, no value moves |
| composite_beta_sign_decomposition, isospin_twist_term | preregistered pins of production numbers; first fail at 4a80f90144 (12-02, 3D tetrahedral binding) | owner call: re-pin or retire |
| isospin_weight_multiplicity, isospin_twist_writhe_scaling | same; first fail at 7462baabbb (12-05, R-b bond budget) | owner call |
| qbeta_extensivity_is_the_failure_probe | upstream qbeta-interface-w-deciding-test re-run in 90d999716f (qou-bmz8); spread now 1.24 | owner call |
| c_knot_cancellation_conditioning_probe | assertion kappa(4He) < 0.01 was already false when the witness was committed (kappa = 0.788) | headline claim false on current data; owner call |

Not regenerated (other arcs): the qou-k54t downstream four, beta-stability-line, ring-mass-alpha-beta.

## 2026-12-19 regeneration (thread "Regenerate drifted witnesses from bisect", PR 15947)

- Regenerated: probe-full-theta-binding, probe-theta-carry-binding, option-e-kl-betti-contributive-deuteron, option-e-v8-hecke-involution-isospin-mirror (qou-k54t downstream), probes/beta-stability-line, probes/ring-mass-alpha-beta. All exit 0.
- KL-Betti verdict FLIPS on current caches: CONTRIBUTIVE -> anti-contributive (sum_betti -1.026 -> +0.504). The 2026-06-24 audit doc and docs/coordination/option-e.md still say contributive; not edited.
- probe_theta_carry_binding now serialises with fmt (raw float64 9 -> 0).
- Still failing, owner call raised in the thread: composite_beta_sign_decomposition and isospin_twist_term (455 rows now exothermic vs preregistered none), isospin_weight_multiplicity (median 92.68 -> 84.86), isospin_twist_writhe_scaling (315.8 -> 327.8), qbeta_extensivity_is_the_failure (Delta_tr/A spread 1.24, premise "flat to 6.7%" gone), c_knot_cancellation_conditioning (kappa(4He) 0.788; C_knot spread now 3.52x not 59x, so the "one ill-conditioned denominator" headline is false on current data).

- 2026-12-19 13:40Z owner card: "Retire all six to fsh-guts". Done in PR 15953: the 12 files are in fsh-guts/retired-probes/2026-12-19-qou-ty63 (c1d6552c92), and the 5 manifest stems are removed. With PR 15947 this covers every item the coordinator assigned. The bisect's other drift (sections A and B: dps-only changes, gg-binding-mass-chart, ocneanu) was not in this assignment.

Not regenerated (other arcs): the qou-k54t downstream four, beta-stability-line, ring-mass-alpha-beta.

## More drift reported by the I14 drain thread (PR 15955, batch 7), 2026-12-19 13:52Z

Re-running these producers changes their payload, so they stay in that baseline for their owners. Not yet bisected:
l10n36-genus, error-attribution, closed-web-qilp, hecke-h3-exact-fingerprint, m1-kappa-site-distribution, m1-opp-sign-large-n, rev-e-infinity-block-sup-relaxation.
Caveat from that thread: its container had no scipy or snappy, so a NOT_WRITTEN result there can come from the environment rather than the producer.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 claimed (thread "Clear stalled milestone items, part 1", https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE)
Re-ran the drifted producers. Ten witnesses refreshed with no value moved, one broken import fixed (qbeta-e0-is-derived); they go in with the compute PR after #17401. Held for the owner because values move: alpha-multiple-excess, bridge-n-test (2), nucleon-down-quark-strand, nucleon-down-strand-self-energy, m-qclt-approx, normalization-reconciliation-phase5l2, probe-mup-dressing-attribution, qbeta-bring-embedding-magnitude, qbeta-c3-swing-gate, error-attribution.

2026-12-22: m1-kappa-site-distribution, m1-opp-sign-large-n and rev-e-infinity-block-sup-relaxation re-run: no drift beyond rounding. Owner card posted on refreshing the eleven whose values moved.

## 2026-12-22 closed
PR #17570 merged. Producers with only metadata or rounding drift are refreshed and one broken import is fixed. The eleven whose values moved were refreshed in PR #17625 (owner card "Refresh all eleven").

## Summary of Changes
Producers with only metadata or rounding drift are refreshed and one broken import is fixed. The eleven whose values moved were refreshed in PR #17625 (owner card "Refresh all eleven").
