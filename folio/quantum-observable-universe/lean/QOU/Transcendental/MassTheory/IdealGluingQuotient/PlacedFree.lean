import QOU.Transcendental.MassTheory.IdealGluingQuotient.EqOneOfDevRel
import QOU.Transcendental.MassTheory.IdealGluingQuotient.DevRelOfMem

/-!
# The space of an ideal gluing: `placed_free`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.MassTheory.IdealGluingQuotient`.

Archimedean step: T3 `placed_free`
-/

set_option autoImplicit false

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Complex QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.PlacedTetSides
open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius
open QOU.Core.IdealTetHermitianFaces QOU.Core.DevelopedTets QOU.Core.TetHolonomy
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing
open QOU.Core.TetTileGroup
open QOU.Core.TetFaceCorners

/-- **The pairing group acts freely on `ℍ³`.** -/
theorem placed_free {n : ℕ} [NeZero n] (D : PlacedIdealGluing n) (hC : D.Conditions) {γ : SL2C} (hγ : γ ∈ D.pairGroup)
    {y : Fin 3 → ℝ} (hy : y ∈ upperHalf) (h : poincareExt (γ : SL2C) y = y) : γ = 1 := by
  have hwf := hC.wellFormed
  have hpp := hC.pair_partner
  have hβ : ∀ i k, Horiz (D.stdForms i k).β := fun i k => horiz_tetForms_β _ _ _ k
  have hγr : Reach D.toGluing D.pair 0 0 γ := (reach_iff_mem_closure hwf hpp hC.consistent hC.connected 0 γ).2 hγ
  letI : TopologicalSpace (TetIdx D.toGluing D.pair 0) := ⊥
  haveI : DiscreteTopology (TetIdx D.toGluing D.pair 0) := ⟨rfl⟩
  obtain ⟨x, hx⟩ := (placed_tet_tiling D hC).1.2 ⟨y, hy⟩
  obtain ⟨⟨⟨j, z⟩, hz⟩, rfl⟩ := Quotient.exists_rep x
  obtain rfl : z = ⟨y, hy⟩ := hx
  have hj : y ∈ tetTile D.stdForms D.g 1 j := hz
  have hj' : y ∈ tetTile D.stdForms D.g 1 (holSMul hγr j) := by
    rw [mem_tetTile_smul, one_mul]
    have := (mem_tetTile_poincareExt hβ γ 1 j hy).1 hj
    rwa [h, mul_one] at this
  have hrel : tetRel D.stdForms D.g 1 y j (holSMul hγr j) := devRel_of_mem D hC ⟨y, hy⟩ hj hj'
  exact eq_one_of_devRel D hC.toEdgeConditions hγr hy h hj hrel

end QOU.Archimedean.IdealPoincareGlobalStep
