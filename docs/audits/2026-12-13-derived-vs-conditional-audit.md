# Derived versus Conditional: where the labels disagree (2026-12-13)

Bean `qou-zjf8` (handoff `qou-cohd`). Read on `main` at `b46c7b0f3`, not from older audits.
The rule used: a row is **Derived** only if a sorry-free Lean theorem states the claim with no
open hypothesis class and no free hypothesis that carries the content. Otherwise it is
Conditional, Selected or Fit.

## Literature

Nothing external decides these labels. They are internal consistency questions between the
scorecard witness, `ACCURACY.md`, the paper prose, the Lean and the beans. The cited sources
for individual rows (Koide 1983 for the lepton balance; Behrens–Bühring for the Fermi function;
Jimbo and Drinfeld for the Hecke presentation) are unchanged here.

## 1. Muon history

| Date | Commit | Row | Value | Label |
|---|---|---|---|---|
| 2026-11-24 | `22427adb433` | bare `m_μ` at the proton pin | +211.206 ppb (9.70σ on the mass, 9.49σ on the ratio) | "Derived (proton q0)" |
| 2026-11-29 | `33817b9fc75`, `06d10e78356` | same | same | Calibration |
| 2026-11-29 | `626436a5d5b` | same | same | Conditional (owner ruling) |
| 2026-12-08 | `92b6ded3d5c` | Type-B `(2,1)` counterterm `m_μ` | −1.025 ppb (−0.047σ) | Conditional |
| 2026-12-09 | `337cb591c05` | same | same | Derived |
| 2026-12-12 | `56405cb206a` | same | same | Conditional (owner card) |

The better muon (−1.025 ppb) is the Type-B row, and it is Conditional: the Lean theorem
`typeBHiggsPoleSplitClass_of_equipartition` (TypeBMuonEquipartitionDischarge.lean:724) takes
the ℤ/3 equipartition, the cancellation with free `Λ_Bor = 8G m_e` and the shift
`12 → 12 − δk` as hypotheses. The probe found `8G` the only hit of 22 preregistered scales
(ratio 1.00466). Before 2026-05-28 `q₀` was pinned on the muon, so the muon error was zero by
construction; that was never a prediction. The bare row has been in `ACCURACY.md` throughout.

The 2026-12-12 relabel is a commit message, not a row in `owner-rulings.md`.

## 2. The 13 Derived rows in `scorecard-epistemic-status.witness.json`

None passes the rule above.

| Row | What the Lean actually needs |
|---|---|
| `m_tau_over_m_e` | `koide_fibre_generation_weight` (KoideFibreGenerationWeight.lean:76) takes the Koide balance `hbal` as a hypothesis; `UntwistedYukawaProjectorBridge` has no instance |
| `charge_Q` | basis witness says `match_Q: false` (writhe matches I₃, not Q); real source CartanMaxwellContinuumLimit.lean:233 rests on N34, N46, N37 |
| `bbn_mass5_gap`, `bbn_mass8_gap`, `fusion_li6_sign`, `fusion_12rxn_signs` | rest on the Tait-cap bond-count choice (ToricConicOpt/FusionResonance.lean:171–184); the script cites the wrong namespace `QOU.Optimization.FusionResonance` |
| `nn_scatt_sign_dichotomy` | `a_t > 0` assumed (Category6Cal3PionScaleMap.lean:144) |
| `nn_1s0_rebound_sign` | ansatz choice (ElectricalCollisionSaddle.lean:730, :747) |
| `high_energy_folding_rebound` | choices (ElectricalFoldingRebound.lean:1061) |
| `proton_polarizability_signs` | hypotheses (Category6…:226) |
| `network_cycle_rank_jump` | the no-go is derived; the amplification is conditional |
| `deconfinement_thresholds` | hypotheses (Category6…:296) |
| `ew_cartan_sin2tw_boundary` | needs N34, N46 (`α₁ = α₂` is an identification defining M_U, owner ruling on PR 14065) |

Seven of these cite a Lean theorem that does not state the scored claim. Relabelling them is a
claim change and goes to the owner on a card.

The 8 Unclassified rows: `colour_fidelity_tower` (retired or refuted), `hecke_1d_chain`
(diagnostic), `binding_w6_fundamental_port` (Conditional or retired), `alpha_seifert` and
`alpha_legacy_cs` (refuted), `coulomb_3h_3he` (exploratory), `mirror_coulomb` (Conditional),
`vsepr` (not a model prediction). The witness also lacks rows for α_s, m_H, m_t, m_b and PMNS,
which `ACCURACY.md` scores.

## 3. Wording mismatches (status word disagrees with the Lean)

Fixed in this PR (wording only, no number or claim changes):

1. `intro-sm-26-parameters.md` row 24: Type-B muon now conditional.
2. `intro-sm-completeness-synopsis.md` row 29: equipartition and scale 8G conditional.
3. `sm-params-intro.md`: hook muon moved out of the derived list.
4. `ACCURACY.md` lines 176, 997, 1108, with the generator and template: "Derived m_μ" to "Conditional m_μ".
5. `TypeBMuonEquipartitionDischarge.lean` docstring (:11, :722): "Unconditional" removed; hypotheses named.
6. `intro-sm-26-parameters.md` rows 2, 21, 22: stale N15 citation replaced by N12 (owner ruling 2026-12-12: N15 merged into N18; the weak carriers sit in N12).

Open, needing the owner: `m_tau` Derived to Conditional; reopen `qou-h1e0` (closed with no card,
body still says Open); `qou-brng`'s orphaned kernel; T(3,5) versus N12 T(2,4) as the weak carrier;
odd windings {3,5,7} still in `lepton-meson-torus-knot-dictionary.md` and
`lepton-continuant-recurrence.md`; W36 witness dps and hash mismatch (regenerate); PR 13467 still open.
Stale beans `qou-pj82`, `qou-y0mq`, `qou-b1k4`, `qou-5iaz` get notes (their rows are now Conditional).

`generate-accuracy-scorecard.py --check` already fails on `main` (`accuracy-headlines.witness.json`
stale, import-cone warnings on the lipkin-nogami, surface-symmetry and color-tube witnesses).
This PR edits `ACCURACY.md` by hand to match the generator change and does not regenerate.

## 4. How to make Conditionals Derived: grouping by class

Most classes mix two kinds of field:

- **identification fields** (observable = closed form), which no proof can discharge, and
- **choice fields** (a scale, a bond count, a shift), which are the real blocker.

Proposal: split each class. The identification becomes a `def`; the choice becomes the class.
A row is then Derived when its choice is derived, Selected when it is chosen.

Classes that unlock most rows on their own: `FormCPinned` 4 (10 jointly), `WatsonFcc` 3,
`WeakAxial` 2. As packages: the weak package (8 classes) unlocks 18 rows; production binding and
Coulomb about 8 each. By how often they appear: `LinearSpectralMeasure` 14,
`ThreeStrandPortCap` 13, `ShellTerm` 10.

Consolidations proposed:

- C1. `NucleonSplitScale`, `BorromeanDiquark` and the Type-B strong split are one schema; keep one, the rest become comparison columns.
- C2. Six bond-share classes become one `BondShareRule`.
- C3. `StrongChargeSymmetric` and `StrongChargeSymmetryK3` are the same.
- C4. The `OneDensity` and `SitePackedCharge` range fields are identical.
- C5. `FccGamowTeller` should take `[ElectroweakVevFixedPointClassP]`; cite Behrens–Bühring once.
- C6. One `BorromeanScale` class for `Λ_Bor = 8G m_e`, C9-Λ, `d_Bor` and `α = 8G m_e`.
- C7. A shared Bring–Schwinger normalisation.

Classes that constrain nothing or are trivially inhabited: `AlphaPreformationUnity`,
`CellFibreSteps`, `RuledTraceDeuteronBond`, `UniformSphereFccCharge`, `SharedG*`,
`OuterRadiative`, `InnerGammaW`, `WeylBalancedFiniteQDilogScale`. `StrongChargeSymmetric` has a
global instance. A9 can be marked cited (Jimbo, Drinfeld). The fitted 12 (D7) should block all
q₀-dependent rows or none.

`m_μ` cannot become Derived: D6 is the CAL-2 definition and D7 is a fit.

## 5. Higher strand counts

More strands give larger "atoms" but no new relation: the S-polynomial table showed more strands
add no new relation, and none of the Conditional classes above is discharged by a larger braid.
The classes are discharged by deriving their choice fields, not by more strands.

## 6. Per-row blocking choice and owner (owner cards 2026-12-13: relabel all 13; split identification from choice)

After the relabel the scorecard reads Calibration 3, Derived 0, Selected 5, Conditional 71,
Unclassified 8. Rows are grouped by the choice that blocks them; deriving that choice is what
turns the group Derived. Owner thread is where the work is routed.

| Group | Rows | Blocking choice (what must be derived) | Owner thread |
|---|---|---|---|
| G1 Lepton pin | m_mu, m_mu_type_b, delta_m_np_strong_type_b, m_n_borromean_quadrupole, delta_m_np_borromean_quadrupole, q_beta_borromean_quadrupole | D7: the fitted 12 in m_p/m_e = 2(Vol/ħ²)F_Bor − 12 (and for Type-B the scale Λ_Bor = 8G m_e and shift 12 → 12 − δk) | Close mass-tower and nuclear named choices |
| G2 Koide | m_tau_over_m_e | the Koide balance hbal (UntwistedYukawaProjectorBridge, no instance) | Derive quark and neutrino masses |
| G3 Decay functional | q_beta_free_neutron, m_n, delta_m_np, m_n_em_insertion, kashaev_hbar_readout, beta_tm_rows, q_beta_nine_strand, q_beta_tritium_15_strand, rank_two_fermi_hop_qbeta, sylvester_blob_qbeta_qalpha | D1/D2/D5: the reading that the weak amplitude is the weight-trace functional on the selected V³ elements; D8 ħ-derivative reading; nine-strand and tritium closures | Close mass-tower and nuclear named choices |
| G4 Production binding | binding_pauli_ladder(+_edge_share), binding_one_cell_edge_share, binding_edge_share_unknown_mechanism, q_beta_pauli_ladder, q_beta_pauli_pairing, binding_min_port_budget, binding_contact_budget, tetrahedral_3d_simplicial, nuclear_rest_mass_3d, binding_one_density(+3 octahedral variants), deuteron_counit_skein, ruled_trace_2h | A1 ThreeStrandPortCap (premise SymmetricSaturatedStrandPlacement), A2 LinearSpectralMeasure, the bond/edge-share rule (six classes, consolidation C2), shell term A15, StrongChargeSymmetric | Close mass-tower and nuclear named choices |
| G5 Coulomb | coulomb_3h_3he_watson_fcc, coulomb_3h_3he_fcc_poisson, mirror_coulomb_cell_q0sq, mirror_coulomb_site_sum, mirror_coulomb_watson_fcc, dd_mirror_split_fcc, dd_mirror_split_watson_fcc, be8_wkb_width | the charge-geometry choice: uniform sphere r₀^FCC vs Watson blob with d_Bor = 8G_q ħc/m_p (consolidation C6) vs site packing; α-preformation unity | this thread |
| G6 α_EM | alpha_form_b, alpha_form_c, rydberg_form_b, rydberg_form_c | the two-loop Bloch–Schwinger coefficient | Derive two-loop alpha coefficient |
| G7 Weak scale | v_weak, and through it tau_n_*, ft_00, t_half_* | the Bring–Schwinger fixed point v = N_v m_p (the integer N_v) | Derive Higgs prefactor and weak-scale integer |
| G8 Weak axial | g_a_zero, g_a_shared_g, mu_p_mu_n, v_ud_cayley, tau_n_* (5), ft_00_superallowed, t_half_3h_mirror, t_half_137cs_1u | the Cayley parametrisation of g_A and V_ud, the shared G, the outer/inner radiative dressing, FCC Gamow–Teller selection | Derive CKM and PMNS texture parameters (V_ud); rest unowned, this thread |
| G9 Charge and EW boundary | charge_Q, ew_cartan_sin2tw_boundary | the charge reading Q = writhe/2 and named choices N34, N46, N37 (α₁ = α₂ is now an identification that defines M_U; 3/8 at M_U holds at a defined scale and is Derived only once the Lean bar is met; the sin²θ_W comparison at M_Z stays open) | Close fundamental named choices; Derive weak-mixing running period |
| G10 Baryon number | gamma_p_kms | the Borromean split (G1) and the baryon spectral bounds; superselection itself is proved from them (`baryonNumberModSuperselection_three_and_proton_stability`) | Fix strong-CP and colour-bridge classes |
| G11 Collision and network | bbn_mass5_gap, bbn_mass8_gap, fusion_li6_sign, fusion_12rxn_signs, nn_scatt_sign_dichotomy, nn_1s0_rebound_sign, high_energy_folding_rebound, proton_polarizability_signs, network_cycle_rank_jump, deconfinement_thresholds | Tait-cap bond count nTait = min(C(A,2), 3⌊A/2⌋); a_t > 0; saddle ansatz; fold choices; Category-6 hypotheses; TL cycle-rank step | this thread |

The field-level split (identification field versus choice field, class by class) is the next
step; this table names the choice each group is waiting on.

## 7. Identification versus Conditional (owner 2026-12-13; N46 ruled a conjecture)

A field is an **identification** when it names a physics term as a model object ("the photon is
1 + φ₀σ₀ + φ₁σ₁ + φ₀₁σ₀σ₁⁻¹", "the muon is 4₁", "the weak amplitude is the weight-trace
functional") and carries no number, scale, integer, selection against data, or claim Lean
could prove or refute. A row is Identification only if every open field is one. Applied to the
71 Conditional rows, none qualifies: each carries a non-definitional field as well (the fitted 12,
a scale Λ, selected V³ elements, saturation of the Tait cap, B-superselection of decays, N46,
a share/geometry/coefficient choice). Identification is therefore recorded as a field-level tag.
The Tait cap splits into the identification "a bond joins equal-colour ports, one port per colour
per nucleon" and the choice "the ground state saturates the bond count".

**Further identification tags (flavour thread, PR 14089, 2026-12-13).** Four fields are
identifications: each class only defines the quantity, so an instance exists trivially.

| Field | Row | Note |
|---|---|---|
| `\|V_ud\|` as the Cayley entry (`v_ud_cayley`) | v_ud | misses the data by +17σ; the identification is a definition, the comparison is the physics claim |
| `g_A^(0)` | g_A | defines the bare axial coupling; the dressing to the measured g_A is a separate choice |
| `y_b = y_τ` | flavour textures | GUT-style unification read as a definition of the Yukawa pairing |
| the seesaw formula | neutrino masses | defines the light-neutrino mass from the heavy scale; the scale itself is a choice |

These tags do not move any row out of Conditional: each row still carries a non-definitional
field (a scale, a dressing, a texture choice). A pure identification that misses the data, as
`|V_ud|` does, is a falsified identification, recorded as a negative and not as a fit to repair.

**Citation tag, and the strong-CP split (owner card 2026-12-13 13:21Z, "Split the labels";
recorded in owner-rulings.md on PR 14115).** A field is a **citation** when it rests on an
external published result rather than on a choice made here. The strong-CP and baryon-number
fields split as follows:

| Field | Tag |
|---|---|
| colour = the octonion stabiliser su(3) | Identification |
| allowed processes = SM processes | Identification |
| Ellis–Gaillard loop estimate of the induced θ | Citation |
| 't Hooft's ΔB ∈ 3ℤ | Citation |
| the Borromean split (G1) | Conditional |
| the baryon spectral bounds (G10, `gamma_p_kms`) | Conditional |

`baryonNumberModSuperselection_three_and_proton_stability` already proves the
superselection class from these inputs, so `gamma_p_kms` stays Conditional only through the
last two rows.

**Weak-mixing boundary (owner ruling on PR 14065).** `α₁ = α₂ at M_U` is an
**identification**: it defines the scale M_U. That clears this blocker for
`ew_cartan_sin2tw_boundary`, so the 3/8 Cartan ratio holds at a defined scale. The row stays
Conditional on N34 and N46, which belong to other threads. It becomes Derived only once the
Lean bar is met. The sin²θ_W comparison at M_Z remains open.

**Identification becomes a row status (owner card "Both", flavour thread, 16:44Z).** The
scorecard gains a sixth status, **Identification**: computed with no fitted parameter, every
field either an identification or a citation, nothing left for a proof to establish.
`g_a_zero` is the first such row (its class field only defines g_A^(0); the 5/3 is cited).
`v_ud_cayley` stays Conditional: its two class fields are identifications, but the
coefficient 4 in the Cayley form is a named choice, and by the rule of this section one
non-identification field keeps the row Conditional. Counts: Conditional 70, Identification 1.
The SKOS concept `estimate-status/identification` still has to be added to the
folio-assistant-sci scheme (`glossary/estimate-status.glossary.json`); this session cannot
reach that repository.

## 8. Merge with main (2026-12-19)

Main gained its own Identification status on 2026-12-15 (owner card "New kind, ident: labels", issue #15018). Under that rule the status is assigned by the producer to a Conditional row whose every named hypothesis is an `ident:` block, and it is never written by hand in `ROWS`. That ruling is later than the 2026-12-13 card that made `g_a_zero` Identification, so this branch now follows it:

- `g_a_zero` is written Conditional again. Its gloss keeps the identification fields. It moves to Identification once those fields are their own `ident:` block, separate from the coefficient-4 choice in `conj:weak-axial-cabibbo-cayley`, which `v_ud_cayley` shares. No number moves.
- This branch's own Identification definition (status docstring, glossary term, template paragraph) is dropped in favour of main's.
- `m_mu_type_b` follows main (Selected, by inheritance from the fitted proton constant 12).
- `m_tau_over_m_e` stays Conditional, now on Koide K-b alone: the owner card of 2026-12-13 14:02Z made K-a a term definition and kept the row Conditional on K-b. Main still showed this row as Derived.

After PR #14165 (merged 2026-12-18):

- The four Tait rows (`bbn_mass5_gap`, `bbn_mass8_gap`, `fusion_li6_sign`, `fusion_12rxn_signs`) cite `ToricConicOpt.TaitCapBound.card_le_nTait`. The bond bound follows from the port identification; the one open item is the saturation choice, that the ground state attains the cap. Attainment itself is proved for A = 4, 5, 6, 8, 12.
- `deconfinement_thresholds` cites `QOU.Observations.DeconfinementRootOrderFromHSq`. The ordering q_D < q_N is proved from h² = x and x_D < x_N; the one open item is the comparison q₀ < q_D.

Counts after the merge: Calibration 3, Derived 0, Selected 11, Conditional 66, Identification 1 (`v_weak`), Unclassified 8.
