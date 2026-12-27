# Uncited negative results: ledger (2026-12-10)

**Why this file exists.** The compute ↔ paper audit of 2026-12-10 (`origin/main` @ `721d1cb7`, section 0 and clusters U3, U5, U6, U8, U11, U13) found negative results that no block, ACCURACY row or index cites. Owner card, 2026-12-10, verbatim: *"These are generally for the auto log/documentts, unless it is the negation of an external result"* (recorded in [`docs/coordination/owner-rulings.md`](../coordination/owner-rulings.md)). So these results are recorded here and in their own audit documents, not in the paper. A paper remark is written only where a negative contradicts an external published result. **None of the entries below does that** (see the last column). Each one refutes or fails to support one of the project's own routes, conjectures or preregistered bars, so none is a paper candidate.

This ledger is an index. The numbers come from the linked witnesses and documents and are not recomputed here. Nothing was re-run for this file.

Status words: **negative** = the preregistered bar or the hypothesis failed; **diagnostic** = an anatomy with no bar; **flag** = a selection or fitting hazard, never to be promoted.

## 1. α-decay (U3, U4, U16)

| Probe (under `computations/probes/`) | Prereg | Result | Detailed record | Metric / arm caveat | External result negated? |
|---|---|---|---|---|---|
| `alpha_q_labelling`, `alpha_q_symmetry` | yes | **negative.** The B2 six-orientation average lowers the step-only Q_α error from 128 % to 99 %, and all three preregistered bars fail (α ≤ 90 %, roughness ≤ 2.5, β ≤ P + 5) | [`2026-12-07-alpha-q-labelling.md`](2026-12-07-alpha-q-labelling.md); Lean `AlphaStepLabelling.lean` | step-only metric with measured ⁴He, on the superseded arm P. **Not comparable** with the production 18.44 % Q_α row | no |
| `alpha_q_structure` | no | **diagnostic.** 81 % of the Q_α squared error is roughness, concentrated in the strong step (4.53 MeV) rather than the shell (0.71) or Coulomb (0.005) step | [`2026-12-07-alpha-q-structure.md`](2026-12-07-alpha-q-structure.md) | exploratory (no preregistration) | no |
| `alpha_preformation_bound` | no | structural bound: which bare-WKB emitters an S ≤ 1 preformation can close | Lean `AlphaPreformationBound.lean` | exploratory | no |

## 2. β-decay routes tried (U5)

| Probe | Prereg | Result | Detailed record | External? |
|---|---|---|---|---|
| `beta_residual_shell_locus` | yes | **negative.** T1 fails: the residual has no shell locus | [`2026-12-05-beta-residual-shell-locus.md`](2026-12-05-beta-residual-shell-locus.md) | no |
| `beta_log_coordinates` | yes | **negative** (allPassed false). The log-coordinate change is identical to first order | [`2026-12-06-beta-decay-q-in-log-coordinates.md`](2026-12-06-beta-decay-q-in-log-coordinates.md) | no |
| `beta_conversion_strong_split` | yes | **negative** | [`2026-12-05-beta-conversion-strong-split.md`](2026-12-05-beta-conversion-strong-split.md) | no |
| `beta_conversion_charge_symmetric` | yes | route recorded | [`2026-12-07-beta-conversion-charge-symmetric.md`](2026-12-07-beta-conversion-charge-symmetric.md) | no |
| `beta_surface_conversion`, `beta_isospin_heisenberg_lift` | yes | route recorded | [`2026-12-07-beta-analog-isospin-split.md`](2026-12-07-beta-analog-isospin-split.md) | no |
| `beta_isospin_step` | partial | diagnostic anatomy | [`2026-12-05-beta-isospin-step-anatomy.md`](2026-12-05-beta-isospin-step-anatomy.md) | no |
| `beta_accuracy_table` | yes | table + structural map | [`2026-12-05-beta-decay-accuracy-table-and-structural-map.md`](2026-12-05-beta-decay-accuracy-table-and-structural-map.md) | no |
| `composite_qbeta_error_ablation` | no | diagnostic ablation (exploratory) | [`2026-12-04-composite-qbeta-error-ablation.md`](2026-12-04-composite-qbeta-error-ablation.md) | no |
| `beta_average_vs_arranged` | yes | structural, reaches Lean | [`2026-12-07-beta-average-vs-arranged.md`](2026-12-07-beta-average-vs-arranged.md) | no |
| `beta_pair_creation_word`, `beta_routes_two_term` | yes | routes recorded | [`2026-11-21-beta-pair-creation-word-proposal.md`](2026-11-21-beta-pair-creation-word-proposal.md), [`2026-11-21-beta-routes-two-term-rerun.md`](2026-11-21-beta-routes-two-term-rerun.md) | no |
| `qbeta_pairwise_em_split` | yes | route with **no document** until now; witness `probes/qbeta_pairwise_em_split/qbeta-pairwise-em-split.witness.json` (allPassed true) | this ledger | no |

All of these were measured on arms that are now superseded (tetrahedral or earlier). The production Q_β⁻ row (#13354 arm_4, 9.63 %) does not rest on any of them.

## 3. Free neutron lifetime (U6), **flag**

| Probe | Prereg | Result | Record | External? |
|---|---|---|---|---|
| `tau_n_rc_gA_matrix` | yes | 4 trials, 1 pass (shared-G + Seng/CMS radiative correction, −0.01 %). The model-only RC fails (+4.29 / +2.33 %). Preregistered verdict: **"not evidence"** | [`2026-12-05-tau-n-rc-ga-matrix.md`](2026-12-05-tau-n-rc-ga-matrix.md) | no. The passing cell **uses** the external Seng/CMS RC, which agrees with it; what fails is the project's model-only RC. **Do not promote the passing cell**: that would be selection against the target |

## 4. Binding hypotheses (U8)

| Witness (under `computations/`) | Result | Record | External? |
|---|---|---|---|
| `probes/binding-von-neumann-entropy-test.witness.json` (2026-08-29) | test of the owner conjecture B = E₀·S_vN on ²H/³H/³He (Hecke seminormal per-block evaluation). It finds finite block entropies but does not establish the law | this ledger | no (owner conjecture) |
| `probes/binding-volume-difference-probe.witness.json` (2026-11-20) | **negative.** B = ρ·[Vol(atom) − Vol(free)] with derived volumes does not close A ≥ 3: log-trace volume −55…−90 % with no derived ρ; every \|tr_M\| < 2 (elliptic, no real length); ΔVol ≡ 0 by additivity on the derived word | this ledger | no (owner conjecture) |
| `probes/two-nucleon-binding-law-comparison-probe.witness.json` (2026-11-21) | every candidate two-nucleon law evaluated on the same exact channel data; **no law chosen** | this ledger | no |
| `probes/single_level_binding_gg/single-level-binding-gg.witness.json` (2026-11-25, prereg) | **negative** (allPassed false): the corpus single-level binding on the γγ candidate words | this ledger | no |
| `probes/demand-stability-ame2020-and-z126-mp-probe.witness.json` (2026-11-28) | positive sweep (all 3,558 AME2020 nuclides plus the Z = 126 shell solved for `QOU.Confinement.demand_stability`), uncited. Listed for completeness | this ledger | n/a |

## 5. Colour weighting and the Q_β colour factor (U11)

| Witness | Result | External? |
|---|---|---|
| `probes/colour-weighting-markov-universality.witness.json` | the fitted proportionality constant **is** the Markov z_D (D and T); the weighted generator occurs once in the word | no |
| `probes/deuteron-interface-colour-weighting.witness.json` | **negative for closing the gap.** Colour weighting closes < 0.1 % of the deuteron binding gap (about 1e−3 of what it would have to explain); bean qou-19jc's "derived" row is the colour-blind interface | no |
| `probes/colour-weighting-trace-magnitude.witness.json` | colour weighting moves the deuteron trace by 1.41e−4 relative; the canonical Rust path lands on the colour-blind arm (the witness is stale by hash) | no |
| `probes/colour-weighting-across-mixed-nuclei.witness.json` | **allPassed false.** The sparse multiply does not reproduce the committed dense deuteron arms (a tooling failure, not a physics result) | no |
| `probes/qbeta_colour_factor/qbeta-colour-factor.witness.json` (prereg) | Deligne sl₂ ⊠ sl₃ colour factor on the ruled D1 Q_β cell: every member F ≤ 1, **nothing selected** | no |
| `probes/qbeta_colour_gl6/qbeta-colour-gl6.witness.json` (prereg) | U_q(gl₆) isospin+colour: 8 preregistered members × 3 words, **nothing selected** | no |

## 6. Networks (U13)

| Probe | Prereg | Result | Record | External? |
|---|---|---|---|---|
| `k6_network_derivation` | yes | **negative** | [`2026-12-05-k6-network-derivation.md`](2026-12-05-k6-network-derivation.md) | no |
| `contact_graph_determinant` | yes | **negative** (P2 failed) | [`2026-12-06-contact-graph-determinant.md`](2026-12-06-contact-graph-determinant.md) | no |
| `repulsive_strength_from_network` | yes | one hit (K₆ at k′ = 3) in 168 trials: **flag**, a look-elsewhere hit; not evidence | [`2026-12-05-repulsive-strength-network-conductance.md`](2026-12-05-repulsive-strength-network-conductance.md) | no |
| `massive_laplacian_coulomb_cell` | no | positive (10/10 held); exploratory. Candidate (ii) remark beside the site-packed-charge conjecture, which is a content choice for the owner | [`2026-12-03-massive-laplacian-coulomb-cell.md`](2026-12-03-massive-laplacian-coulomb-cell.md) | n/a |

## 7. Other selection flags noted by the audit

- `computations/h2o-angle-gb-truncation-inverse.witness.json` solves for the fraction that lands on 104.5°, so it is **inverse-fitted against the target**. It stays out of the paper; at most it can appear as a fitted comparison.
- Superseded binding-error anatomy cluster (U7: `binding_error_budget`, `binding_error_anatomy`, `binding_error_structure`, `light_band_overbinding`, `light_band_oes`, `pairing_strand_scale`, `quartet_junction_weight`, `strong_volume_inter_quartet`, `binding_lit_tests`, `binding_to_mass_propagation`) was measured on the tetrahedral arm (5.41 %), which is no longer production. Its documents stay as they are; the ACCURACY Table 3.1b note on binding-to-mass propagation is labelled as belonging to that arm.

## Literature

None of these negatives contradicts a published result, so no external claim is disputed here. The external inputs the entries rest on are the AME2020 evaluation (Wang et al., Chin. Phys. C 45 (2021) 030003) for every nuclear comparison, and, for the τ_n matrix, the Seng et al. / Czarnecki–Marciano–Sirlin radiative-correction values, which agree with the one passing cell rather than being contradicted by it. The probe documents linked above carry their own literature sections.
