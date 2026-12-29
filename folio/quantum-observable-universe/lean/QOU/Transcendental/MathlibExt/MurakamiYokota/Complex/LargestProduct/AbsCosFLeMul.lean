import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.LargestProduct.DistZEq

/-!
# The largest partial product: `abs_cosF_le_mul`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `abs_cosF_le_mul`
-/

set_option autoImplicit false

open Filter Topology Set

namespace MathlibExt.MurakamiYokota

theorem abs_cosF_le_mul (b x : ℝ) : |cosF b x| ≤ 2 * |x - (|b|)| := by
  have h := abs_cos_sub_cos_le (|b|) x
  rw [Real.cos_abs, abs_sub_comm (|b|)] at h
  rw [cosF, ← mul_sub, abs_mul, abs_two]
  linarith

end MathlibExt.MurakamiYokota
