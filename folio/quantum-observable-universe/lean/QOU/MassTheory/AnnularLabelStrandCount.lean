/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Tactic
import Mathlib.RingTheory.MvPolynomial.WeightedHomogeneous
import QOU.MassTheory.InvariantsBeyondMassTrace
import QOU.MassTheory.LabelledMassTrace

/-!
# The annular label separates the three-strand leptons from the two-strand bosons

Owner, 2026-12-07 (01:43Z): *"Fix issues and resolving anomalies"* (option C of the card on the
lepton/boson label). Issue #12662, audit `docs/audits/2026-12-07-anomaly-forcing-lepton-number-generations.md`.

Under the lepton ladder N5 the muon `σ₁⁴σ₂⁻¹` and the tau `σ₁⁶σ₂⁻¹` are words on **three**
strands closing to the torus links `T(2,4)` and `T(2,6)`; the `W` and `Z` of
`ident:electroweak-higgs-torus-link-triplet` are the words `σ₁⁴` and `σ₁⁶` on **two** strands,
closing to the same links. A Markov-invariant quantity (the mass) cannot separate them.

## Background (cited, not formalised here)

The HOMFLY skein of the annulus is graded by the winding number around the axis: the core curve
`A_m` winds `m` times, the variable `h` winds `0` times, and the closure of a braid on `n` strands
winds `n` times, so its class is homogeneous of weight `n` (Turaev, *The Conway and Kauffman
modules of the solid torus*, 1988; Aiston–Morton, J. Knot Theory Ramif. 7 (1998) 463).

## Results

* `AnnularLabelGraded` — **conjecture class, no instance**: on top of N31, the label of an
  `n`-strand word is nonzero and of weight `n`. It extends `AnnularParticleLabel` by the cited grading.
* `mesonAnnular_weight`, `electronAnnular_weight` — the two values N31 already fixes have weight
  2 and 3, so the extension is consistent with them.
* `label_ne_of_strands_ne` — under the class, words on different numbers of strands carry
  different labels.
* `muon_label_ne_W`, `tau_label_ne_Z` — hence the muon is told from the `W`, and the tau from the
  `Z`, by the label. Conditional on N31 and the cited grading. No number moves.
* `colour_factor_one_lepton_boson` — **Negative for the colour reading** (backup D, preregistered
  in `computations/probes/lepton_boson_colour_label/`): under N30 the colour factor is `1` on the
  muon, tau, `W` and `Z` words alike, so colour does not separate them. Under N30 only the weak
  label (the boson strand read as its 2-cable) does, which again reads the strand count.
-/

namespace QOU.MassTheory.AnnularLabelStrandCount

open MvPolynomial QOU.MassTheory.InvariantsBeyondMassTrace

/-- Winding weight: `h ↦ 0`, `A_m ↦ m`. -/
def wt : AnnVar → ℕ
  | .h => 0 | .A1 => 1 | .A2 => 2 | .A3 => 3

/-- **Conjecture (no instance).** N31 together with the cited winding grading of the annular
skein: the label of a word on `n` strands is nonzero and of weight `n`. -/
class AnnularLabelGraded (label : ℕ → Word → MvPolynomial AnnVar ℤ) : Prop
    extends AnnularParticleLabel label where
  ne_zero : ∀ n w, label n w ≠ 0
  graded : ∀ n w, IsWeightedHomogeneous wt (label n w) n

theorem mesonAnnular_weight : IsWeightedHomogeneous wt mesonAnnular 2 := by
  unfold mesonAnnular
  refine IsWeightedHomogeneous.add ?_ ?_
  · simpa [wt] using (isWeightedHomogeneous_X ℤ wt AnnVar.A1).pow 2
  · simpa [wt] using (isWeightedHomogeneous_X ℤ wt AnnVar.h).mul (isWeightedHomogeneous_X ℤ wt AnnVar.A2)

theorem electronAnnular_weight : IsWeightedHomogeneous wt electronAnnular 3 := by
  unfold electronAnnular
  refine IsWeightedHomogeneous.add ?_ ?_
  · simpa [wt] using (isWeightedHomogeneous_X ℤ wt AnnVar.A1).mul (isWeightedHomogeneous_X ℤ wt AnnVar.A2)
  · simpa [wt] using (isWeightedHomogeneous_X ℤ wt AnnVar.h).mul (isWeightedHomogeneous_X ℤ wt AnnVar.A3)

theorem label_ne_of_strands_ne (label : ℕ → Word → MvPolynomial AnnVar ℤ) [AnnularLabelGraded label]
    {n m : ℕ} (hnm : n ≠ m) (v w : Word) : label n v ≠ label m w := by
  intro h
  apply hnm
  exact (AnnularLabelGraded.graded (label := label) n v).inj_right
    (AnnularLabelGraded.ne_zero (label := label) n v) (h ▸ AnnularLabelGraded.graded m w)

/-- `σ₁^k` as a word (positive first generator, `k` times). -/
def sigma1Pow (k : ℕ) : Word := List.replicate k (false, true)

/-- Muon `σ₁⁴σ₂⁻¹`, tau `σ₁⁶σ₂⁻¹` (three strands); `W = σ₁⁴`, `Z = σ₁⁶` (two strands). -/
def muon : Word := sigma1Pow 4 ++ [(true, false)]
def tau : Word := sigma1Pow 6 ++ [(true, false)]
def wBoson : Word := sigma1Pow 4
def zBoson : Word := sigma1Pow 6

theorem muon_label_ne_W (label : ℕ → Word → MvPolynomial AnnVar ℤ) [AnnularLabelGraded label] :
    label 3 muon ≠ label 2 wBoson :=
  label_ne_of_strands_ne label (by decide) _ _

theorem tau_label_ne_Z (label : ℕ → Word → MvPolynomial AnnVar ℤ) [AnnularLabelGraded label] :
    label 3 tau ≠ label 2 zBoson :=
  label_ne_of_strands_ne label (by decide) _ _

section ColourBackup

open QOU.MassTheory.LabelledMassTrace

/-- Letters in the `LabelledMassTrace` encoding. -/
def muonL : List Letter := List.replicate 4 (0, 1) ++ [(1, -1)]
def tauL : List Letter := List.replicate 6 (0, 1) ++ [(1, -1)]
def wL : List Letter := List.replicate 4 (0, 1)
def zL : List Letter := List.replicate 6 (0, 1)

theorem colour_factor_one_lepton_boson {K : Type*} [CommRing K] (t : K)
    (F : List StrandLabel → List Letter → K) [ColourSingletChannelRule t F] :
    F [lepton, lepton, lepton] muonL = 1 ∧ F [boson, boson] wL = 1 ∧
      F [lepton, lepton, lepton] tauL = 1 ∧ F [boson, boson] zL = 1 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;>
    exact ColourSingletChannelRule.colourless_one (t := t) _ _ (by decide)

end ColourBackup

end QOU.MassTheory.AnnularLabelStrandCount
