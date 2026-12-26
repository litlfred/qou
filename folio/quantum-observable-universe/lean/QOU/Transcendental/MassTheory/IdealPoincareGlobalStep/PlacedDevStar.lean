import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.PlacedTetConnected
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.PlacedTetStar

/-!
# Local stars of the developed tetrahedra, in the subspace `ℍ³`

`placed_tet_star`, read in the subspace `ℍ³` of `ℝ³`. This is the hypothesis of
`devMap_isLocalHomeomorph_isSeparatedMap`. The condition at the cusps is not used.

Archimedean step: T3 placed_dev_star
-/

set_option autoImplicit false

namespace QOU.Archimedean.IdealPoincareGlobalStep

open QOU.Core.IdealGluingCombinatorics QOU.Core.QuaternionPoincare QOU.Core.DevelopedTets
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing

/-- **Every point of a developed tetrahedron has a local star**, in the subspace `ℍ³`. -/
theorem placed_dev_star {n : ℕ} [NeZero n] (D : PlacedIdealGluing n) (hC : D.EdgeConditions)
    (j : TetIdx D.toGluing D.pair 0) (x : ↥(upperHalf : Set (Fin 3 → ℝ))) (hx : x ∈ D.devTile j) :
    ∃ St : Finset (TetIdx D.toGluing D.pair 0),
      ∃ U : Set ↥(upperHalf : Set (Fin 3 → ℝ)), IsOpen U ∧ x ∈ U ∧
      (∀ k ∈ St, x ∈ D.devTile k) ∧ (U ⊆ ⋃ k ∈ St, D.devTile k) ∧
      (∀ k ∈ St, ∀ k' ∈ St, ∀ y ∈ U, y ∈ D.devTile k → y ∈ D.devTile k' → D.devRel y k k') ∧
      (∀ k ∈ St, ∀ y ∈ U, y ∈ D.devTile k → ∀ k', D.devRel y k k' → k' ∈ St) ∧
      (∀ k ∈ St, D.devRel x j k) := by
  obtain ⟨St, U, hUo, hxU, h1, h2, h3, h4, h5⟩ := placed_tet_star D hC j x.1 hx
  refine ⟨St, Subtype.val ⁻¹' U, hUo.preimage continuous_subtype_val, hxU, h1, fun y hy => ?_,
    fun k hk k' hk' y hy => h3 k hk k' hk' y.1 hy, fun k hk y hy => h4 k hk y.1 hy, h5⟩
  obtain ⟨k, hk, hyk⟩ := Set.mem_iUnion₂.mp (h2 hy)
  exact Set.mem_iUnion₂.mpr ⟨k, hk, hyk⟩

end QOU.Archimedean.IdealPoincareGlobalStep
