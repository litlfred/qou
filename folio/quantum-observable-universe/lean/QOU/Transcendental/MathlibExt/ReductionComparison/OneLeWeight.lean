import QOU.Transcendental.MathlibExt.ReductionComparison.PolishSpaceUnits

/-!
# The comparison theorem for a group with a set of representatives of controlled growth, step 2 of 5: `one_le_weight`

The overview is in `QOU.Transcendental.MathlibExt.ReductionComparison`.

Archimedean step: T3 `SquareIntegrableForms.one_le_weight`
-/

namespace MathlibExt.SquareIntegrableForms

open Set MeasureTheory SmoothForms HermitianSquares HomogeneousFunction TopologicalSpace
open scoped Topology ContDiff ENNReal

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [FiniteDimensional ℝ A] [CompleteSpace A]
  [StarRing A] [StarModule ℝ A] [NormedStarGroup A] [NormOneClass A] {Γ : Type} [Group Γ]
  {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [CompleteSpace E]
  {ι : Type} [Fintype ι] {𝕜 : ι → Type*} [∀ i, RCLike (𝕜 i)]
  {V : ι → Type} [∀ i, NormedAddCommGroup (V i)] [∀ i, InnerProductSpace (𝕜 i) (V i)]
  [∀ i, FiniteDimensional (𝕜 i) (V i)] [∀ i, Module ℝ (V i)] [∀ i, IsScalarTower ℝ (𝕜 i) (V i)]

/-- The weight of a unit. -/
noncomputable def weight (g : Aˣ) : ℝ := ‖(g : A)‖ * ‖(↑g⁻¹ : A)‖

omit [NormedAlgebra ℝ A] [FiniteDimensional ℝ A] [CompleteSpace A] [StarRing A] [StarModule ℝ A]
  [NormedStarGroup A] in
theorem one_le_weight (g : Aˣ) : 1 ≤ weight g := by
  have h := norm_mul_le (g : A) ↑g⁻¹
  rwa [g.mul_inv, norm_one] at h

end MathlibExt.SquareIntegrableForms
