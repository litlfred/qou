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
| `ew_cartan_sin2tw_boundary` | needs `α₁ = α₂` plus N34, N46 |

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
