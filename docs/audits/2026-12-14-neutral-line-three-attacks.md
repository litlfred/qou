# The neutral line of V: three attacks (preregistration)

Date: 2026-12-14. Owner choice on the card "Which attack on the neutral line of V should I run?": *"Try all"*.
Premise under attack: the neutral line of `V` (former N42, now inside N12): `Q = T₃ + Y` vanishes on one weight line of `V`; equivalently `6 y_Q = ±1`, equivalently the hypercharge circle is glued with winding `w = ±1` (`HyperchargeScaleNotAnomalyFixed.neutral_iff_least`).
Analysis only. No measured value enters. Predictions are written before any probe runs.

## Corpus already read (literature and corpus first)

- `NeutralVLineSearch.lean`: `dirac_e_iff_neutral_vLine` (Λ²V pairs with a member of `L` as charge conjugates iff a line of `V` is neutral), `dirac_nu_iff_neutral_vLine`, `integral_singlets_without_neutral_line`.
- `NeutralVLineCoev.lean`: no algebra morphism `𝟙 → V`; coevaluation neutral for every `y_V`.
- `HyperchargeWittClass.lean`: `glue_iff` (level-one isotropy iff `n = ±5` in `ℤ/30`, `n = 30 Y`).
- `HyperchargeScaleNotAnomalyFixed.lean`: anomaly freedom is scale-blind; `neutral_iff_least`; `three_not_faithful_five_not_neutral`.
- `Su3Su2U1Z6GroupAndCommutant.lean`: trace ratio `3/8 ↔ α² = 1/36`.
- `appendix-standard-model/lepton-word-gauge-ledger.md`: "The gauge quantum numbers are not on the word … The halved writhe w/2 is not the electric charge."
- `docs/coordination/2026-12-07-open-questions-literature-leads.md`: Bichon, Etingof–Ostrik, Bichon–De Rijdt–Vaes already held; a fibre functor exists in every dimension, so a line is a choice unless an axiom picks it.

## Attack 1: the electron bridge

- **E1 (recorded, not a probe).** The card stated the bridge as "the crossing charge of a lepton word equals its label's line charge". The corpus has no crossing charge for a lepton word: it puts electric charge on the module and says `w/2` is not the charge. So the bridge cannot be stated on the word.
- **E2 (prediction: already proved).** The module form of the bridge, "the charged weak singlet Λ²V is the charge conjugate of a member of `L`" (the electron's charge is vector-like), is equivalent to the neutral line. Prediction: this is `NeutralVLineSearch.dirac_e_iff_neutral_vLine`; no new Lean is needed.
- **E3 (prediction: negative).** Grep whether the corpus forces the charged-lepton pairing (`L` with Λ²V) from anything other than the Higgs doublet vacuum of N12. Prediction: it does not; every route found goes through the Higgs vacuum, so E2 moves the premise without removing it.

## Attack 2: why the winding is ±1

Winding `w` means `Q_w = T₃ + (w/6) Y'`, `Y' = (2,2,2,−3,−3)`, so `y_Q = ∓w/6` and the abelian label of the quark doublet is `n = 30 y_Q ≡ ∓5w (mod 30)`.

- **W1 (Lean, prediction: true).** Level-one isotropy of the diagonal `ℤ/6` at the label `5w` holds iff `w ≡ ±1 (mod 6)`. In particular it holds at `w = 5` (`5·5 = 25 ≡ −5`). So the Witt glue does not exclude `w = 5`.
- **W2 (Lean, prediction: true).** Any condition on the winding that depends only on `w mod 6` (the centre `ℤ/6`: faithfulness, isotropy, the Witt class, `H^⊥/H`) and holds at `w = −1` holds at `w = 5`. So no centre-level condition gives the neutral line.
- **W3 (prediction: already proved).** What separates `w = ±1` from `w = ±5` is archimedean: `tr Q²` on `5`, i.e. the trace ratio `3/8` (`Su3Su2U1Z6GroupAndCommutant`, `3/8 ↔ α² = 1/36`). Prediction: a restatement, not a derivation.
- **W4 (prediction: negative).** Grep for a framework fact that bounds `|w|` or `tr Q²` without assuming the answer. Prediction: none.

## Attack 3: make it its own named choice

Draft a register row stating the premise as a signed weight-line idempotent of the charge on `V`, for the owner's card. Draft only; the register and its count are not changed in this commit or without a tap.

## Results

Preregistration commit: `07689537b2` (cherry-picked unchanged onto main from local `002830beb8`). Lean: `folio/quantum-observable-universe/lean/QOU/StandardModel/NeutralLineWindingCentreBlind.lean` (sorry-free; axioms `propext`, `Classical.choice`, `Quot.sound`; `centre_blind` uses none). Strangler ratchets clean.

| Claim | Prediction | Outcome |
|---|---|---|
| E1 | recorded | Holds. The bridge cannot be stated on the word; the corpus puts charge on the module. |
| E2 | already proved | Confirmed: `NeutralVLineSearch.dirac_e_iff_neutral_vLine` (also `QuarkHyperchargeFromDeterminant.neutral_lepton_iff_neutral_vLine`, `NamedChoiceReductions`). No new Lean. |
| E3 | negative | Confirmed. Every route to the charged-lepton pairing goes through the Higgs doublet vacuum of N12; `bring-a4-seesaw-pmns-conjecture.md` records the charged-lepton Clebsch arms as open (`selected = none`). |
| W1 | true | Proved: `glue_at_winding_iff` (isotropic iff `w ≡ ±1 mod 6`). |
| W2 | true | Proved: `label_periodic`, `faithful_periodic`, `centre_blind`, `five_glues_without_neutral_line`. |
| W3 | already proved | Confirmed: `Su3Su2U1Z6GroupAndCommutant` (`3/8 ↔ α² = 1/36`). |
| W4 | negative | Confirmed. No corpus fact bounds `|w|` or `tr Q²`; the only "least" is `neutral_iff_least`, which restates the premise. |

**What this shows.** The neutral line cannot come from anything that lives on the centre `ℤ/6` (faithfulness, the level-one glue, the Witt class), because all of these see the winding only mod 6, and `5 ≡ −1`. It cannot come from the perturbative anomalies (scale-blind, already proved). It is equivalent to the electron's charge being vector-like and to the trace ratio `3/8`, and both of those are restatements. What would separate `w = ±1` from `w = ±5` has to measure the size of `w`, and the corpus has no such fact. So the premise is a genuine choice at the present state of the corpus.

## Attack 3: draft register row (not applied)

> | | **N-new** | The electric charge on the weak doublet `V` is a signed weight-line idempotent: `Q|_V` has eigenvalues `{0, ±1}` (one weight line neutral). Equivalent forms, all proved: `6 y_Q = ±1`; least faithful `ℤ/6` winding (`neutral_iff_least`); the charged singlet Λ²V is the charge conjugate of a member of `L` (`dirac_e_iff_neutral_vLine`); trace ratio `3/8`. Not derivable from the centre: every `ℤ/6` condition holds at winding 5 (`five_glues_without_neutral_line`); not from anomaly freedom (`neutral_lepton_not_scale_invariant`). | N46 |

Applying it moves the premise out of N12 into its own row and raises the counted total by one. It needs the owner's tap.
