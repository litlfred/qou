import Mathlib.Analysis.RCLike.Basic
import Mathlib.RingTheory.Complex
import Mathlib.RingTheory.Norm.Basic

/-!
# The archimedean places of a number field, step 1 of 3: `abs_norm_eq`

The overview is in `QOU.Transcendental.MathlibExt.NumberFieldPlaces`.

Archimedean step: T3 `GeneralLinear.abs_norm_eq`
-/

namespace MathlibExt.GeneralLinear

open Module

/-- The absolute value of the norm from `ℝ` or `ℂ` to `ℝ`. -/
theorem abs_norm_eq {𝕜 : Type*} [RCLike 𝕜] (z : 𝕜) :
    |Algebra.norm ℝ z| = ‖z‖ ^ finrank ℝ 𝕜 := by
  have h₁ : Algebra.norm ℝ (RCLike.conjAe (K := 𝕜) z) = Algebra.norm ℝ z :=
    Algebra.norm_eq_of_algEquiv _ z
  have h₂ : z * RCLike.conjAe (K := 𝕜) z = algebraMap ℝ 𝕜 (‖z‖ ^ 2) := by
    refine (RCLike.mul_conj z).trans ?_
    rw [map_pow]
  have h₃ := congrArg (Algebra.norm ℝ) h₂
  rw [map_mul, h₁, Algebra.norm_algebraMap, ← pow_mul, mul_comm 2, pow_mul, ← _root_.sq,
    ← sq_abs] at h₃
  exact (pow_left_inj₀ (abs_nonneg _) (pow_nonneg (norm_nonneg _) _) two_ne_zero).1 h₃

end MathlibExt.GeneralLinear
