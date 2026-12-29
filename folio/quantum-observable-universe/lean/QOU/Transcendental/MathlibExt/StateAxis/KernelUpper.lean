import QOU.Transcendental.MathlibExt.StateAxis.KernelEq
import QOU.Transcendental.MathlibExt.StateAxis.ExtensionUpper

/-!
# The integrand above the real axis

One step towards the state integral with `φ_b^{A+D}` for `b²` on the imaginary axis.

Archimedean step: T3 kernel_upper
-/

set_option autoImplicit false

namespace Complex.StateAxis

open MeasureTheory Filter Topology Set

open Complex.Faddeev in
/-- **For `b² = it` the integrand is at most a multiple of `e^{upper(z)/t}`** above the real axis and to the left of
`Re z = 1`. -/
theorem kernel_upper {A D : ℕ} (hAD : A + D = 3) (m : ℝ) {t : ℝ} (ht : 0 < t) (h1 : 2 * Real.pi * t ≤ 1) {b w z : ℂ}
    (hr : 0 < b.re) (hb : b ^ 2 = t * I) (hw : 2 * b * w = 1 + b ^ 2 + z) (hy : 0 ≤ z.im) (hx : z.re ≤ 1) :
    ‖powKernel A D b (m / b) w‖ ≤ Real.exp 54 * Real.exp (upper A m z / t) := by
  have pi := Real.pi_pos
  have u := (extension_upper ht h1 hr hb hw hy).1 hx
  rw [kernel_eq A D m ht hb hw, hAD]
  calc _ ≤ (Real.exp 18 * Real.exp ((QOU.MathlibExt.cLiTwo (-exp (Real.pi * I * z))).re / (2 * Real.pi * t))) ^ 3 *
        Real.exp ((-(A * Real.pi / 4 * ((z ^ 2).re - 1)) + Real.pi * m * (1 + z.re)) / t) := by
        gcongr
        nlinarith [sq_nonneg t]
    _ = _ := by
        rw [← Real.exp_add, ← Real.exp_nat_mul, ← Real.exp_add, ← Real.exp_add]
        congr 1
        rw [upper]; push_cast; field_simp; ring

end Complex.StateAxis
