import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.SaddlePoint.PhiCReEqZero

/-!
# The saddle point: `cosRoot_zero`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `cosRoot_zero`
-/

set_option autoImplicit false

open Complex Filter Topology Set

namespace MathlibExt.MurakamiYokota

theorem cosRoot_zero : cosRoot 0 = exp ((Real.pi / 3 : ℝ) * I) := by
  have h := cosRoot_ofReal (z := 1 / 2) (u := 0) (by norm_num) (by simp; norm_num)
  rw [h, Complex.exp_mul_I, ← Complex.ofReal_cos, ← Complex.ofReal_sin, Real.cos_pi_div_three,
    Real.sin_pi_div_three]
  congr 3
  rw [show (1 : ℝ) - (1 / 2) ^ 2 = 3 / 2 ^ 2 by norm_num, Real.sqrt_div (by norm_num),
    Real.sqrt_sq (by norm_num)]

end MathlibExt.MurakamiYokota
