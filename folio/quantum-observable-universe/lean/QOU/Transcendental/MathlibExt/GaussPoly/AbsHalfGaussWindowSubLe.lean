/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.MathlibExt.GaussianSumBounds.IntegralIoiExpNegMulSqLe

/-!
# Half-window Gaussian integral against `√(π/a)/2`

For `a, T > 0`: `0 ≤ √(π/a)/2 − ∫_0^T e^{−a x²} dx ≤ e^{−aT²}/(aT)`.  The window integral differs
from the half-line value by the tail `∫_T^∞`, which `integral_Ioi_exp_neg_mul_sq_le` bounds.
Stage 3 of the 4₁ `1/N` fixed-order cut (`docs/audits/2026-12-18-fourone-one-over-n-cut-plan.md`).

Archimedean step: T3 abs_half_gauss_window_sub_le
-/

namespace MathlibExt

open Real MeasureTheory Set

/-- `|∫_0^T e^{−a x²} − √(π/a)/2| ≤ e^{−aT²}/(aT)` for `a, T > 0`. -/
theorem abs_half_gauss_window_sub_le {a T : ℝ} (ha : 0 < a) (hT : 0 < T) :
    |(∫ x in (0:ℝ)..T, Real.exp (-a * x ^ 2)) - √(π / a) / 2|
      ≤ Real.exp (-a * T ^ 2) / (a * T) := by
  have hint := (integrable_exp_neg_mul_sq ha)
  have hsplit : ∫ x in Ioi (0:ℝ), Real.exp (-a * x ^ 2)
      = (∫ x in Ioc (0:ℝ) T, Real.exp (-a * x ^ 2)) + ∫ x in Ioi T, Real.exp (-a * x ^ 2) := by
    rw [← setIntegral_union (Set.Ioc_disjoint_Ioi le_rfl) measurableSet_Ioi
      hint.integrableOn hint.integrableOn, Set.Ioc_union_Ioi_eq_Ioi hT.le]
  rw [integral_gaussian_Ioi] at hsplit
  rw [intervalIntegral.integral_of_le hT.le]
  have htail := integral_Ioi_exp_neg_mul_sq_le ha hT
  have hpos : 0 ≤ ∫ x in Ioi T, Real.exp (-a * x ^ 2) :=
    setIntegral_nonneg measurableSet_Ioi fun x _ => (Real.exp_pos _).le
  rw [abs_le]
  constructor <;> linarith

end MathlibExt
