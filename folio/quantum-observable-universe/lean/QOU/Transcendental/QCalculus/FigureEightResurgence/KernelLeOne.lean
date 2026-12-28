import QOU.Transcendental.QCalculus.FigureEightResurgence.NormKernelLe
import QOU.Transcendental.QCalculus.FigureEightResurgence.IntegralLeVol

/-!
# The integrand to the left of the middle line

One step of the chain in `FigureEightResurgence.lean`.

`sinh(xs) ≤ x sinh s` by convexity, and `sinh τs ≥ τs`. So the real part of the exponent is not
positive.

Archimedean step: T3 kernel_le_one
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- To the left of the middle line the integrand is at most `1`. -/
theorem kernel_le_one {b : ℝ} (hb : 0 < b) {x ω : ℝ} (hx0 : 0 ≤ x) (hx1 : x ≤ 1) {w : ℂ}
    (hw : 2 * b * w = 1 + b ^ 2 - x + ω * I) : ‖nrm b * Complex.Faddeev.stateKernel b 0 w‖ ≤ 1 := by
  have hτ : 0 < b ^ 2 := by positivity
  have := norm_kernel_le hb (y := -x) (ω := ω) (w := w) (by rw [abs_neg, abs_of_nonneg hx0]; linarith)
    (by rw [hw]; push_cast; ring) (M := fun _ => 0) integrableOn_zero (fun s hs => ?_)
  · simpa using this
  have S := Real.sinh_pos_iff.2 hs
  have T := Real.sinh_pos_iff.2 (mul_pos hτ hs)
  have X : 0 ≤ Real.sinh (x * s) := Real.sinh_nonneg_iff.2 (by positivity)
  have h1 := (integral_le_vol hx0 hx1).2.1 s hs
  have h2 : Real.sinh (x * s) / Real.sinh s ≤ x := by
    have : 0 ≤ x - Real.sinh (x * s) / Real.sinh s := by
      by_contra hc
      exact absurd h1 (not_le.2 (div_neg_of_neg_of_pos (not_le.1 hc) (by positivity)))
    linarith
  have h3 : b ^ 2 * s ≤ Real.sinh (b ^ 2 * s) := Real.self_le_sinh_iff.2 (by positivity)
  have h4 : Real.sinh (x * s) * Real.cos (ω * s) / (s * Real.sinh (b ^ 2 * s) * Real.sinh s) ≤ x / (b ^ 2 * s ^ 2) := by
    calc _ ≤ Real.sinh (x * s) * 1 / (s * (b ^ 2 * s) * Real.sinh s) := by
          gcongr; exact Real.cos_le_one _
      _ = Real.sinh (x * s) / Real.sinh s / (b ^ 2 * s ^ 2) := by field_simp
      _ ≤ _ := by gcongr
  rw [neg_mul, Real.sinh_neg, neg_mul, neg_div, neg_div]
  linarith

end QOU.QCalculus.FigureEightResurgence
