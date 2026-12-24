/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.MathlibExt.GaussPoly.AbsHalfGaussWindowSubLe

/-!
# Two-sided window Gaussian integral against `√(π/a)`

For `a > 0` and `α < 0 < β`:

  `|∫_α^β e^{−a x²} dx − √(π/a)| ≤ e^{−aβ²}/(aβ) + e^{−aα²}/(a(−α))`.

The left half is reflected onto `[0, −α]` (`x ↦ −x`, the integrand is even).  This is the `m = 0`
window moment; the higher ones follow by the exact recursion
`integral_pow_add_two_mul_exp_neg_mul_sq`.  Stage 3 of the 4₁ `1/N` fixed-order cut.

Archimedean step: T3 abs_gauss_window_sub_sqrt_le
-/

namespace MathlibExt

open Real MeasureTheory Set

theorem abs_gauss_window_sub_sqrt_le {a α β : ℝ} (ha : 0 < a) (hα : α < 0) (hβ : 0 < β) :
    |(∫ x in α..β, Real.exp (-a * x ^ 2)) - √(π / a)|
      ≤ Real.exp (-a * β ^ 2) / (a * β) + Real.exp (-a * α ^ 2) / (a * (-α)) := by
  have hcont : Continuous (fun x : ℝ => Real.exp (-a * x ^ 2)) := by fun_prop
  have hsplit := intervalIntegral.integral_add_adjacent_intervals
    (hcont.intervalIntegrable (μ := volume) α 0) (hcont.intervalIntegrable (μ := volume) 0 β)
  have hrefl : ∫ x in α..0, Real.exp (-a * x ^ 2) = ∫ x in (0:ℝ)..(-α), Real.exp (-a * x ^ 2) := by
    have h := intervalIntegral.integral_comp_neg (a := α) (b := 0)
      (fun x : ℝ => Real.exp (-a * x ^ 2))
    simp only [neg_sq, neg_zero] at h
    exact h
  have h1 := abs_half_gauss_window_sub_le ha hβ
  have h2 := abs_half_gauss_window_sub_le ha (neg_pos.mpr hα)
  rw [neg_sq] at h2
  rw [← hsplit, hrefl]
  calc |(∫ x in (0:ℝ)..(-α), Real.exp (-a * x ^ 2)) + (∫ x in (0:ℝ)..β, Real.exp (-a * x ^ 2))
          - √(π / a)|
      = |((∫ x in (0:ℝ)..β, Real.exp (-a * x ^ 2)) - √(π / a) / 2)
          + ((∫ x in (0:ℝ)..(-α), Real.exp (-a * x ^ 2)) - √(π / a) / 2)| := by ring_nf
    _ ≤ _ := (abs_add_le _ _).trans (add_le_add h1 h2)

end MathlibExt
