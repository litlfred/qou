import QOU.Transcendental.MathlibExt.FigureEightGrowth.SumLimit.KernelAxis

/-!
# The limit of the sum: `kernel_axis_re`

A step of `SumLimit`.

Archimedean step: T3 kernel_axis_re
-/

set_option autoImplicit false

open Complex Filter Topology Set
open QOU.MathlibExt (cLiTwo)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

variable {u : ℝ}

theorem kernel_axis_re (u : ℝ) : (-(2 * Real.pi) / xiOf u : ℂ).re = -(2 * Real.pi *
    u / ‖xiOf u‖ ^ 2) := by
  rw [div_eq_mul_inv, Complex.inv_def, Complex.normSq_eq_norm_sq, ← mul_assoc,
      Complex.re_mul_ofReal]
  simp [xiOf]; ring

end MathlibExt.FigureEightGrowth
