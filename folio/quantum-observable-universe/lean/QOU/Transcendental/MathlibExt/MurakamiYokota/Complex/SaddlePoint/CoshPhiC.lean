import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.SaddlePoint.CosRootMul

/-!
# The saddle point: `cosh_phiC`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `cosh_phiC`
-/

set_option autoImplicit false

open Complex Filter Topology Set

namespace MathlibExt.MurakamiYokota

/-- **The saddle point equation.** -/
theorem cosh_phiC (u : ℂ) : cosh (phiC u) = cosh u - 1 / 2 := by
  have h := cosRoot_mul u
  have h0 : cosRoot u ≠ 0 := left_ne_zero_of_mul_eq_one h
  rw [Complex.cosh, phiC, neg_neg, Complex.exp_neg, Complex.exp_log h0,
    inv_eq_of_mul_eq_one_right h, cosRoot]
  ring

end MathlibExt.MurakamiYokota
