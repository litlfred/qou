import QOU.Transcendental.MassTheory.IdealGluingDeveloped.Defs

/-!
# The developed space of an ideal gluing: `devPt_eq_iff`

One archimedean statement per module; the overview is in
`QOU.Transcendental.MassTheory.IdealGluingDeveloped`.

Archimedean step: T3 `devPt_eq_iff`
-/

set_option autoImplicit false

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Topology QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.PlacedTetSides
open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius
open QOU.Core.IdealTetHermitianFaces QOU.Core.DevelopedTets QOU.Core.TetHolonomy
open QOU.Core.TetTileGroup
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing

/-- Two points of developed tetrahedra are the same point of the developed space exactly when they are
the same point of `ℍ³` and the tetrahedra are glued there. -/
theorem devPt_eq_iff {n : ℕ} [NeZero n] {D : PlacedIdealGluing n} {j j' : TetIdx D.toGluing D.pair 0}
    {y y' : ↥(upperHalf : Set (Fin 3 → ℝ))} (hj : y ∈ D.devTile j) (hj' : y' ∈ D.devTile j') :
    devPt j y hj = devPt j' y' hj' ↔ y = y' ∧ D.devRel y j j' := by
  have key : ∀ a b, Relation.EqvGen (tileRel D.devTile D.devRel) a b →
      a.1.2 = b.1.2 ∧ D.devRel a.1.2 a.1.1 b.1.1 := by
    intro a b hab
    induction hab with
    | rel a b h => exact h
    | refl a => exact ⟨rfl, Relation.EqvGen.refl _⟩
    | symm a b _ ih =>
      refine ⟨ih.1.symm, ?_⟩
      rw [← ih.1]
      exact Relation.EqvGen.symm _ _ ih.2
    | trans a b c _ _ ih₁ ih₂ =>
      refine ⟨ih₁.1.trans ih₂.1, Relation.EqvGen.trans _ _ _ ih₁.2 ?_⟩
      rw [ih₁.1]
      exact ih₂.2
  exact ⟨fun h => key _ _ (Quotient.exact h),
    fun h => Quotient.sound (Relation.EqvGen.rel _ _ h)⟩

end QOU.Archimedean.IdealPoincareGlobalStep
