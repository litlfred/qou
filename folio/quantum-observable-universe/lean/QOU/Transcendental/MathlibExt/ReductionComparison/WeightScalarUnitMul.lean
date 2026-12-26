import QOU.Transcendental.MathlibExt.ReductionComparison.WeightInv

/-!
# The comparison theorem for a group with a set of representatives of controlled growth, step 4 of 5: `weight_scalarUnit_mul`

The overview is in `QOU.Transcendental.MathlibExt.ReductionComparison`.

Archimedean step: T3 `SquareIntegrableForms.weight_scalarUnit_mul`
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

omit [FiniteDimensional ℝ A] [CompleteSpace A] [StarRing A] [StarModule ℝ A] [NormedStarGroup A]
  [NormOneClass A] in
theorem weight_scalarUnit_mul {r : ℝ} (hr : 0 < r) (g : Aˣ) :
    weight (scalarUnit r hr * g) = weight g := by
  have hs := Real.sqrt_pos.2 hr
  have h₁ : ((scalarUnit r hr * g : Aˣ) : A) = √r • (g : A) := (Algebra.smul_def _ _).symm
  have h₂ : (((scalarUnit r hr * g)⁻¹ : Aˣ) : A) = (√r)⁻¹ • (↑g⁻¹ : A) := by
    rw [mul_inv_rev]
    change (↑g⁻¹ : A) * algebraMap ℝ A (√r)⁻¹ = _
    rw [← Algebra.commutes, Algebra.smul_def]
  rw [weight, h₁, h₂, norm_smul, norm_smul, norm_inv, mul_mul_mul_comm,
    mul_inv_cancel₀ (norm_pos_iff.2 hs.ne').ne', one_mul, weight]

end MathlibExt.SquareIntegrableForms
