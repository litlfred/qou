import QOU.Transcendental.MassTheory.IdealGluingQuotient.FaceValue

/-!
# The space of an ideal gluing: `devRel_of_mem`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.MassTheory.IdealGluingQuotient`.

Archimedean step: T3 `devRel_of_mem`
-/

set_option autoImplicit false

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Complex QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.PlacedTetSides
open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius
open QOU.Core.IdealTetHermitianFaces QOU.Core.DevelopedTets QOU.Core.TetHolonomy
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing
open QOU.Core.TetTileGroup

/-- **Two developed tetrahedra that meet at a point are glued there.** -/
theorem devRel_of_mem {n : ℕ} [NeZero n] (D : PlacedIdealGluing n) (hC : D.Conditions)
    (y : ↥(upperHalf : Set (Fin 3 → ℝ))) {j j' : TetIdx D.toGluing D.pair 0} (hj : y ∈ D.devTile j) (hj' : y ∈ D.devTile j') :
    D.devRel y j j' := by
  letI : TopologicalSpace (TetIdx D.toGluing D.pair 0) := ⊥
  haveI : DiscreteTopology (TetIdx D.toGluing D.pair 0) := ⟨rfl⟩
  have hinj := (placed_tet_tiling D hC).1.1
  have e : (Quotient.mk _ ⟨(j, y), hj⟩ : Developed D.devTile D.devRel) = Quotient.mk _ ⟨(j', y), hj'⟩ := hinj rfl
  have key : ∀ a b, Relation.EqvGen (tileRel D.devTile D.devRel) a b → a.1.2 = b.1.2 ∧ D.devRel a.1.2 a.1.1 b.1.1 := by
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
  exact (key _ _ (Quotient.exact e)).2

end QOU.Archimedean.IdealPoincareGlobalStep
