import QOU.Transcendental.MathlibExt.ReductionComparison.OneLeWeight

/-!
# The comparison theorem for a group with a set of representatives of controlled growth, step 3 of 5: `weight_inv`

The overview is in `QOU.Transcendental.MathlibExt.ReductionComparison`.

Archimedean step: T3 `SquareIntegrableForms.weight_inv`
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

omit [NormedAlgebra ℝ A] [FiniteDimensional ℝ A] [CompleteSpace A] [StarRing A] [StarModule ℝ A]
  [NormedStarGroup A] [NormOneClass A] in
theorem weight_inv (g : Aˣ) : weight g⁻¹ = weight g := by rw [weight, inv_inv, weight, mul_comm]

end MathlibExt.SquareIntegrableForms
