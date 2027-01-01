import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.SaddlePoint.CoshPhiC

/-!
# The saddle point: `cosRoot_ofReal`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `cosRoot_ofReal`
-/

set_option autoImplicit false

open Complex Filter Topology Set

namespace MathlibExt.MurakamiYokota

theorem cosRoot_ofReal {z : ℝ} (h1 : z ^ 2 ≤ 1) {u : ℂ} (hu : cosh u - 1 / 2 = z) :
    cosRoot u = z + (√(1 - z ^ 2) : ℝ) * I := by
  rw [cosRoot, hu, show (1 - (z : ℂ) ^ 2) = ((1 - z ^ 2 : ℝ) : ℂ) by push_cast; rfl,
    show (1 / 2 : ℂ) = ((1 / 2 : ℝ) : ℂ) by push_cast; rfl,
    ← Complex.ofReal_cpow (by linarith), ← Real.sqrt_eq_rpow, mul_comm I]

end MathlibExt.MurakamiYokota
