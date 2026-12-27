/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# Scale comparisons for the wide-window 4₁ bound

With `S = √(π/(√3·π/n))` (so `S² = n/√3`), `Q = 1/(n√n)` and `r = √(√3·(π/n)/2)`, for `n ≥ 10⁶`:
`1/n ≤ (4/3)·S·Q`, `1/n² ≤ Q` and `r³ ≤ (21/4)·Q`.

Archimedean step: T2 fourOneWide_scale_le
-/

namespace QOU.Knot.FigureEightVolume

open Real

theorem fourOneWide_scale_le {n : ℝ} (hn : 10 ^ 6 ≤ n) :
    1 / n ≤ 4 / 3 * Real.sqrt (π / (Real.sqrt 3 * (π / n))) * (1 / (n * Real.sqrt n))
      ∧ 1 / n ^ 2 ≤ 1 / (n * Real.sqrt n)
      ∧ Real.sqrt (Real.sqrt 3 * (π / n) / 2) ^ 3 ≤ 21 / 4 * (1 / (n * Real.sqrt n)) := by
  have hn0 : 0 < n := by linarith
  have hp0 := Real.pi_pos
  have hp := Real.pi_lt_d2
  have h3sq : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  have h3p : 0 < Real.sqrt 3 := Real.sqrt_pos.mpr (by norm_num)
  have h3u : Real.sqrt 3 ≤ 7 / 4 := by nlinarith
  have hsN : 0 < Real.sqrt n := Real.sqrt_pos.mpr hn0
  have hsq : Real.sqrt n ^ 2 = n := Real.sq_sqrt hn0.le
  have hsNN : Real.sqrt n ≤ n := by
    rw [Real.sqrt_le_iff]; exact ⟨hn0.le, by nlinarith⟩
  have hQ : 0 < 1 / (n * Real.sqrt n) := by positivity
  refine ⟨?_, ?_, ?_⟩
  · have hS34 : 3 / 4 * Real.sqrt n ≤ Real.sqrt (π / (Real.sqrt 3 * (π / n))) := by
      apply Real.le_sqrt_of_sq_le
      rw [show π / (Real.sqrt 3 * (π / n)) = n / Real.sqrt 3 by field_simp, mul_pow, hsq,
        le_div_iff₀ h3p]
      nlinarith
    have h1 : 1 / n = Real.sqrt n * (1 / (n * Real.sqrt n)) := by field_simp
    rw [h1]
    have := mul_le_mul_of_nonneg_right hS34 hQ.le
    nlinarith
  · rw [div_le_div_iff₀ (by positivity) (by positivity)]
    have := mul_le_mul_of_nonneg_left hsNN hn0.le
    nlinarith
  · set r := Real.sqrt (Real.sqrt 3 * (π / n) / 2) with hr
    have hr0 : 0 ≤ r := Real.sqrt_nonneg _
    have hr2 : r ^ 2 = Real.sqrt 3 * (π / n) / 2 := Real.sq_sqrt (by positivity)
    have hr2' : r ^ 2 ≤ 3 / n := by
      rw [hr2, show Real.sqrt 3 * (π / n) / 2 = Real.sqrt 3 * π / 2 / n by ring]
      apply div_le_div_of_nonneg_right _ hn0.le
      have := mul_le_mul h3u hp.le hp0.le (by norm_num); linarith
    have hr1 : r ≤ Real.sqrt 3 / Real.sqrt n := by
      rw [le_div_iff₀ hsN]
      have hrs : r * Real.sqrt n = Real.sqrt (r ^ 2 * n) := by
        rw [Real.sqrt_mul (sq_nonneg r), Real.sqrt_sq hr0]
      rw [hrs]
      apply Real.sqrt_le_sqrt
      calc r ^ 2 * n ≤ 3 / n * n := mul_le_mul_of_nonneg_right hr2' hn0.le
        _ = 3 := by field_simp
    calc r ^ 3 = r ^ 2 * r := by ring
      _ ≤ 3 / n * (Real.sqrt 3 / Real.sqrt n) := mul_le_mul hr2' hr1 hr0 (by positivity)
      _ = 3 * Real.sqrt 3 * (1 / (n * Real.sqrt n)) := by field_simp
      _ ≤ 21 / 4 * (1 / (n * Real.sqrt n)) := by
          apply mul_le_mul_of_nonneg_right _ hQ.le; linarith

end QOU.Knot.FigureEightVolume
