import QOU.Transcendental.MathlibExt.StateAxis.AxisDiff

/-!
# The integrand with a linear term is holomorphic

One step towards the state integral with `φ_b^{A+D}` for `b²` on the imaginary axis.

Archimedean step: T3 axis_diff_shift
-/

set_option autoImplicit false

namespace Complex.StateAxis

open MeasureTheory Filter Topology Set

open Complex.Faddeev in
/-- **The integrand with any linear term** is holomorphic wherever `axis_diff` gives it for the integrand without one. -/
theorem axis_diff_shift (A D : ℕ) (u : ℂ) {t : ℝ} (ht : 0 < t) {b : ℂ} (hb : b ^ 2 = t * I) (hr : 0 < b.re) {w : ℂ}
    (hw : 0 < w.re ∨ 0 ≤ 2 * b.re * (w.re + w.im) - t) : DifferentiableAt ℂ (powKernel A D b u) w := by
  have e : powKernel A D b u = fun w => powKernel A D b 0 w * exp (2 * Real.pi * I * u * w) := by
    funext w
    rw [powKernel, powKernel, mul_zero, zero_mul, exp_zero, mul_one]
  rw [e]
  exact (axis_diff A D ht hb hr hw).mul (by fun_prop)

end Complex.StateAxis
