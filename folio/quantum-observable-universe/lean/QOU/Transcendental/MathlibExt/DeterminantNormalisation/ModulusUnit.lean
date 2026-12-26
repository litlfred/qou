import QOU.Transcendental.MathlibExt.DeterminantNormalisation.DeterminantNormActOne

/-!
# The normalisation of the cone of Hermitian squares by the determinant, step 6 of 9: `modulus_unit`

The overview is in `QOU.Transcendental.MathlibExt.DeterminantNormalisation`.

Archimedean step: T3 `HermitianSquares.modulus_unit`
-/

namespace MathlibExt.HermitianSquares

open Set SmoothForms UnitModulus HomogeneousFunction SquareIntegrableForms
open scoped ContDiff Topology

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [FiniteDimensional ℝ A] [CompleteSpace A]

variable [StarRing A] [StarModule ℝ A] [ContinuousStar A]

variable [Nontrivial A] (hd : ∀ g : Aˣ, |LinearMap.det (LinearMap.mulRight ℝ (g : A))| =
  |LinearMap.det (LinearMap.mulLeft ℝ (g : A))|)

include hd

theorem modulus_unit (g : Aˣ) : modulus ℝ ((determinantNorm hd).unit g) = 1 := by
  have h₁ : (determinantNorm hd).toFun ((action A).act ((determinantNorm hd).unit g) 1) = 1 := by
    have h₂ := (action A).mapsTo g one_mem_squares
    rw [HomogeneousFunction.act_unit _ _ one_mem_squares,
      HomogeneousFunction.smul _ (inv_pos.2 ((determinantNorm hd).pos _ h₂)) h₂,
      inv_mul_cancel₀ ((determinantNorm hd).pos _ h₂).ne']
  change |LinearMap.det (LinearMap.mulLeft ℝ (((action A).act _ 1 : Herm A) : A))| ^ _ = 1 at h₁
  rw [abs_det_act hd, coe_one, LinearMap.mulLeft_one, LinearMap.det_id, abs_one, mul_one]
    at h₁
  have h₂ := Real.rpow_inv_natCast_pow (sq_nonneg (modulus ℝ ((determinantNorm hd).unit g)))
    (Module.finrank_pos (R := ℝ) (M := A)).ne'
  rw [h₁, one_pow] at h₂
  replace h₁ := h₂.symm
  exact (pow_eq_one_iff_of_nonneg (modulus_pos _).le two_ne_zero).1 h₁

end MathlibExt.HermitianSquares
