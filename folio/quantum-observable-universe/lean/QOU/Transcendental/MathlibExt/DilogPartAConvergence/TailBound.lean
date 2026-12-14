import QOU.Transcendental.MathlibExt.DilogPartAConvergence.HIntervalIntegrableZero

/-!
# `DilogPartAConvergence`, step 11 of 14: `tail_bound`

Split from `QOU.Transcendental.MathlibExt.DilogPartAConvergence` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartAConvergence.lean`.

Archimedean step: T3 tail_bound
-/

namespace DilogPartAConvergence
open _root_.DilogReflection
open _root_.QPochhammer intervalIntegral MeasureTheory

/-- **B3.4 — tail bound.**  `0 ≤ ∫₀^b h ≤ b·x/(1-x)` for `0 < b ≤ 1`. -/
theorem tail_bound {x b : ℝ} (hx0 : 0 < x) (hx1 : x < 1) (hb0 : 0 < b) (hb1 : b ≤ 1) :
    0 ≤ (∫ u in (0 : ℝ)..b, -Real.log (1 - x * u) / u)
      ∧ (∫ u in (0 : ℝ)..b, -Real.log (1 - x * u) / u) ≤ b * (x / (1 - x)) := by
  have hint := h_intervalIntegrable_zero hx0 hx1 hb0 hb1
  constructor
  · refine intervalIntegral.integral_nonneg hb0.le (fun u hu => ?_)
    rcases eq_or_lt_of_le hu.1 with h0 | h0
    · rw [← h0]; simp
    · exact (h_bounds_Ioc hx0 hx1 h0 (le_trans hu.2 hb1)).1
  · calc (∫ u in (0 : ℝ)..b, -Real.log (1 - x * u) / u)
        ≤ ∫ _ in (0 : ℝ)..b, x / (1 - x) := by
          refine intervalIntegral.integral_mono_on hb0.le hint intervalIntegrable_const
            (fun u hu => ?_)
          rcases eq_or_lt_of_le hu.1 with h0 | h0
          · rw [← h0]; simp; exact div_nonneg hx0.le (by linarith)
          · exact (h_bounds_Ioc hx0 hx1 h0 (le_trans hu.2 hb1)).2
      _ = b * (x / (1 - x)) := by rw [intervalIntegral.integral_const, smul_eq_mul]; ring

end DilogPartAConvergence
