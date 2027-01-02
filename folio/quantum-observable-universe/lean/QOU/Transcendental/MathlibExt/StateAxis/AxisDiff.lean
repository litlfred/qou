import QOU.Transcendental.MathlibExt.StateAxis.AxisInv
import QOU.Transcendental.MathlibExt.PowerStateIntegral.PowKernelAnalyticAt

/-!
# The integrand is holomorphic above the poles

One step towards the state integral with `φ_b^{A+D}` for `b²` on the imaginary axis.

Archimedean step: T3 axis_diff
-/

set_option autoImplicit false

namespace Complex.StateAxis

open MeasureTheory Filter Topology Set

open Complex.Faddeev in
/-- For `b² = it` the integrand is holomorphic at `w` if `Re w > 0` or if `Im z ≥ 0`, where `z = 2bw − 1 − it`. -/
theorem axis_diff (A D : ℕ) {t : ℝ} (ht : 0 < t) {b : ℂ} (hb : b ^ 2 = t * I) (hr : 0 < b.re) {w : ℂ}
    (hw : 0 < w.re ∨ 0 ≤ 2 * b.re * (w.re + w.im) - t) : DifferentiableAt ℂ (powKernel A D b 0) w := by
  refine (AnalyticAt.fun_comp (g := fun p : ℂ × ℂ × ℂ => powKernel A D p.2.1 p.1 p.2.2)
    (f := fun w : ℂ => (0, b, w)) (powKernel_analyticAt hr fun m n e => ?_)
    (analyticAt_const.prod (analyticAt_const.prod analyticAt_id))).differentiableAt
  -- a pole has `Im z = −(2n + 1)t`
  obtain ⟨eb, et⟩ := axis_root ht hb
  have im : b.im = b.re := by have := congrArg im eb; simpa using this
  rw [← sq, hb] at e
  have r := congrArg re e
  have i := congrArg Complex.im e
  simp [im] at r i
  have m0 : (0 : ℝ) ≤ m := Nat.cast_nonneg m
  have n0 : 0 ≤ (n : ℝ) * t := by positivity
  rcases hw with hw | hw
  · have := mul_pos hw hr
    nlinarith
  · nlinarith

end Complex.StateAxis
