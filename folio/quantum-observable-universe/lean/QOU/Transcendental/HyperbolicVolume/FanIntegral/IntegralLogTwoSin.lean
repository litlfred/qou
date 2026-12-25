import QOU.Transcendental.BraidKnotOctonion.Clausen.Cl2Duplication
import QOU.Transcendental.BraidKnotOctonion.Clausen.Cl2TwoPiSub
import QOU.Transcendental.BraidKnotOctonion.Clausen.ClausenEqSeries
import QOU.Transcendental.BraidKnotOctonion.Clausen.IntervalIntegrableLogTwoSin

set_option autoImplicit false

/-!
# The fan integral: `integral_log_two_sin`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.FanIntegral`.

Archimedean step: T3 `integral_log_two_sin`
-/

open Real intervalIntegral MeasureTheory
open scoped Interval

namespace QOU.HyperbolicVolume
open QOU.Knot

/-- `∫_a^b log(2 sin u) du = (Cl(2a) − Cl(2b))/2`, with `Cl = clausen` (the integral form). -/
theorem integral_log_two_sin (a b : ℝ) :
    ∫ u in a..b, Real.log (2 * Real.sin u) = (clausen (2 * a) - clausen (2 * b)) / 2 := by
  have hsub : ∫ u in a..b, Real.log (2 * Real.sin u)
      = (2:ℝ)⁻¹ * ∫ t in (2 * a)..(2 * b), Real.log (2 * Real.sin (t / 2)) := by
    have := intervalIntegral.integral_comp_mul_left
      (fun t => Real.log (2 * Real.sin (t / 2))) (c := 2) (a := a) (b := b) (by norm_num)
    simp only [smul_eq_mul] at this
    rw [← this]
    congr 1; funext u; congr 2; ring_nf
  have hcl : clausen (2 * b) - clausen (2 * a)
      = -∫ t in (2 * a)..(2 * b), Real.log (2 * Real.sin (t / 2)) := by
    unfold clausen
    simp only [intervalIntegral.integral_neg]
    rw [← intervalIntegral.integral_interval_sub_left
      (intervalIntegrable_log_two_sin_half 0 (2 * b))
      (intervalIntegrable_log_two_sin_half 0 (2 * a))]
    ring
  rw [hsub]; linarith

end QOU.HyperbolicVolume
