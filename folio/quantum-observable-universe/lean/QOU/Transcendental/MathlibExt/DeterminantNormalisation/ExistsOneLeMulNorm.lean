import QOU.Transcendental.MathlibExt.DeterminantNormalisation.ExistsModulusMemIcc

/-!
# The normalisation of the cone of Hermitian squares by the determinant, step 8 of 9: `exists_one_le_mul_norm`

The overview is in `QOU.Transcendental.MathlibExt.DeterminantNormalisation`.

Archimedean step: T3 `HermitianSquares.exists_one_le_mul_norm`
-/

namespace MathlibExt.HermitianSquares

open Set SmoothForms UnitModulus HomogeneousFunction SquareIntegrableForms
open scoped ContDiff Topology

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [FiniteDimensional ℝ A] [CompleteSpace A]

variable [StarRing A] [StarModule ℝ A] [ContinuousStar A]

variable [Nontrivial A] (hd : ∀ g : Aˣ, |LinearMap.det (LinearMap.mulRight ℝ (g : A))| =
  |LinearMap.det (LinearMap.mulLeft ℝ (g : A))|)

include hd

omit hd [StarRing A] [StarModule ℝ A] [ContinuousStar A] [CompleteSpace A] in
/-- The elements of determinant `±1` are bounded below. -/
theorem exists_one_le_mul_norm : ∃ C : ℝ, 1 ≤ C ∧ ∀ g : Aˣ, modulus ℝ g = 1 → 1 ≤ C *
    ‖(g : A)‖ := by
  have h₀ : (fun x : A => |LinearMap.det (LinearMap.mulLeft ℝ x)|) 0 < 1 := by
    have h₁ : LinearMap.mulLeft ℝ (0 : A) = (0 : ℝ) • LinearMap.id := by ext; simp
    change |LinearMap.det (LinearMap.mulLeft ℝ (0 : A))| < 1
    rw [h₁, LinearMap.det_smul, zero_pow Module.finrank_pos.ne', zero_mul, abs_zero]
    exact one_pos
  obtain ⟨ε, hε, h⟩ := Metric.eventually_nhds_iff.1
    ((contDiff_det_mulLeft (A := A)).continuous.abs.continuousAt.eventually_lt_const h₀)
  refine ⟨max 1 ε⁻¹, le_max_left _ _, fun g hg => ?_⟩
  have h₁ : ε ≤ ‖(g : A)‖ := by
    by_contra h₂
    refine (h (y := (g : A)) (by rwa [dist_zero_right, ← not_le])).ne hg
  calc 1 = ε⁻¹ * ε := (inv_mul_cancel₀ hε.ne').symm
    _ ≤ max 1 ε⁻¹ * ‖(g : A)‖ := mul_le_mul (le_max_right _ _) h₁ hε.le
        (zero_le_one.trans (le_max_left _ _))

end MathlibExt.HermitianSquares
