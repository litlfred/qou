import Mathlib.Analysis.SpecialFunctions.Complex.Arg

/-!
# The angle between two directions on one side of a line


Archimedean step: T3 arg_div_of_pos
-/

set_option autoImplicit false

open Complex

namespace QOU.HyperbolicVolume.Turning

/-- Two directions on the positive side of a line. -/
theorem arg_div_of_pos {w x y : ℂ} (hx : 0 < (w * x).re) (hy : 0 < (w * y).re) :
    arg (y / x) = arg (w * y) - arg (w * x) := by
  have hx0 : w * x ≠ 0 := fun h => by rw [h] at hx; exact lt_irrefl _ hx
  have hy0 : w * y ≠ 0 := fun h => by rw [h] at hy; exact lt_irrefl _ hy
  have ax := abs_lt.1 (abs_arg_lt_pi_div_two_iff.2 (.inl hx))
  have ay := abs_lt.1 (abs_arg_lt_pi_div_two_iff.2 (.inl hy))
  have hi : arg (w * x)⁻¹ = -arg (w * x) := by
    rw [arg_inv, if_neg (by linarith [Real.pi_pos])]
  have e : y / x = w * y * (w * x)⁻¹ := by
    rw [← div_eq_mul_inv, mul_div_mul_left _ _ (left_ne_zero_of_mul hx0)]
  rw [e, (arg_mul_eq_add_arg_iff hy0 (inv_ne_zero hx0)).2, hi, sub_eq_add_neg]
  rw [hi]
  constructor <;> linarith

end QOU.HyperbolicVolume.Turning
