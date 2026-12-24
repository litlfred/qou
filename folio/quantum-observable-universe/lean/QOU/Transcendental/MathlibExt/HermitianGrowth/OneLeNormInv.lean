import QOU.Transcendental.MathlibExt.HermitianGrowth.ExistsBoundOfInvariant

/-!
# The growth of the invariant primitive on the cone of Hermitian squares, step 9 of 11: `one_le_norm_inv`

The overview is in `QOU.Transcendental.MathlibExt.HermitianGrowth`.

Archimedean step: T3 `HermitianSquares.one_le_norm_inv`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms
open scoped ContDiff Topology InnerProductSpace

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [NormedStarGroup A] [CompleteSpace A] {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F]

variable [NormOneClass A] [CompleteSpace F] {Γ : Type} [Group Γ] {f : Γ →* Aˣ}

omit [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A] [NormedStarGroup A] [CompleteSpace A] in
theorem one_le_norm_inv {g : Aˣ} (hg : ‖(g : A)‖ ≤ 1) : 1 ≤ ‖((g⁻¹ : Aˣ) : A)‖ := by
  have h := norm_mul_le (g : A) ((g⁻¹ : Aˣ) : A)
  rw [Units.mul_inv, norm_one] at h
  exact h.trans (mul_le_of_le_one_left (norm_nonneg _) hg)

end MathlibExt.HermitianSquares
