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

(Filled in after the probes run.)
