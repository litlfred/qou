import QOU.Transcendental.MassTheory.KnotComplementVolume.FigureEightT₁DisjointT₂

/-!
# `KnotComplementVolume`, step 6 of 9: `quotientVolume_figureEight`

Split from `QOU.Transcendental.MassTheory.KnotComplementVolume` so that each module carries one archimedean
step (strangler ratchet `transcendental-per-theorem`, `qou-lean-rules` §7e). The group theory
(Riley's generators, relations, presented groups and holonomies over a commutative ring) is
in `QOU.Core.RileyKnotGroups`; the file's overview is in `KnotComplementVolume.lean`.

Archimedean step: T3 quotientVolume_figureEight
-/

namespace QOU.Archimedean.KnotComplementVolume

open MeasureTheory Set
open QOU.Core.MobiusDivisionRing QOU.Core.RileyParabolicRepresentation
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicMobius
open QOU.Archimedean.HyperbolicManifoldVolume
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

attribute [local instance] mobiusAction

/-- **The named hypothesis for `4₁`** (Poincaré's polyhedron theorem applied to Riley's
face pairings; Thurston notes Ch. 4). A `Prop`-valued class with **no instance**: the
face pairings and edge cycles are proved in `QOU.Core.RileyParabolicRepresentation`;
the conclusion of Poincaré's theorem is not. -/
class FigureEightFundamentalDomain : Prop where
  /-- `T₁ ∪ T₂` is a fundamental domain for Riley's group. -/
  isFundamentalDomain : IsFundamentalDomain rileyGroup₄₁ (figureEightT₁ ∪ figureEightT₂) hypVolume

/-- **`Vol(4₁)`, conditional on the named fundamental domain.** The volume of
`H³/rileyGroup₄₁` is `VOL_4_1 = 2 Cl₂(π/3)`. -/
theorem quotientVolume_figureEight [h : FigureEightFundamentalDomain] :
    quotientVolume rileyGroup₄₁ = ENNReal.ofReal QOU.Knot.FigureEightVolume.VOL_4_1 := by
  have hpi := Real.pi_pos
  have three_lob_pi_div_three : Lob (Real.pi / 3) + Lob (Real.pi / 3) + Lob (Real.pi / 3)
      = Cl_2 (Real.pi / 3) := by
    have h := three_Lob_pi_div_three
    unfold Lob
    linarith
  have hD : IsFundamentalDomain rileyGroup₄₁
      (⋃ i : Fin 2, ![figureEightT₁, figureEightT₂] i) hypVolume := by
    have : (⋃ i : Fin 2, ![figureEightT₁, figureEightT₂] i) = figureEightT₁ ∪ figureEightT₂ := by
      ext p; simp [Fin.exists_fin_two]
    rw [this]; exact h.isFundamentalDomain
  have hmeas : ∀ i : Fin 2, NullMeasurableSet (![figureEightT₁, figureEightT₂] i) hypVolume := by
    intro i; fin_cases i <;> exact (measurableSet_placedIdealTet _ _ _ _ _).nullMeasurableSet
  have hdisj : Pairwise fun i j : Fin 2 => AEDisjoint hypVolume
      (![figureEightT₁, figureEightT₂] i) (![figureEightT₁, figureEightT₂] j) := by
    intro i j hij
    fin_cases i <;> fin_cases j
    · exact absurd rfl hij
    · exact figureEightT₁_disjoint_T₂.aedisjoint
    · exact figureEightT₁_disjoint_T₂.symm.aedisjoint
    · exact absurd rfl hij
  have hT : ∀ (m : ℂ) (t : ℝ), hypVolume (placedIdealTet (placeAt m) t (Real.pi / 3)
      (Real.pi / 3) (Real.pi / 3)) = ENNReal.ofReal (Cl_2 (Real.pi / 3)) := by
    intro m t
    rw [hypVolume_placedIdealTet _ _ (by positivity) (by positivity) (by positivity)
      (by linarith) (by linarith) (by linarith) (by ring), three_lob_pi_div_three]
  rw [quotientVolume_eq_sum rileyGroup₄₁ _ hmeas hdisj hD, Fin.sum_univ_two]
  simp only [Matrix.cons_val_zero, Matrix.cons_val_one]
  rw [figureEightT₁, figureEightT₂, hT, hT, ← ENNReal.ofReal_add
    QOU.Knot.Cl_2_pi_div_three_pos.le QOU.Knot.Cl_2_pi_div_three_pos.le,
    QOU.Knot.FigureEightVolume.VOL_4_1]
  ring_nf

end QOU.Archimedean.KnotComplementVolume
