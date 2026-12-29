import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.Edges.KernelCShift

/-!
# The other edges of the contour: `kernelC_re`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `kernelC_re`
-/

set_option autoImplicit false

open Complex Filter Topology Set
open MathlibExt.FigureEightGrowth

namespace MathlibExt.MurakamiYokota

theorem kernelC_re (u : ℂ) : (2 * Real.pi * I / xiC u).re = 2 * Real.pi * (xiC u).im / ‖xiC u‖ ^ 2 ∧
    (-(2 * Real.pi) / xiC u).re = -(2 * Real.pi * u.re / ‖xiC u‖ ^ 2) := by
  rw [Complex.div_re, Complex.div_re, Complex.normSq_eq_norm_sq, xiC_re]
  constructor <;> simp <;> ring

end MathlibExt.MurakamiYokota
