import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.GrowthRate.ExistsGap

/-!
# The growth rate for small parameters: `exists_near`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `exists_near`
-/

set_option autoImplicit false

open Complex Filter Topology Set ClausenFunctionMathlibFiller
open MathlibExt.FigureEightGrowth
open QOU.MathlibExt (cLiTwo continuousOn_cLiTwo_closedBall)

namespace MathlibExt.MurakamiYokota

/-- Near the saddle point of `u = 0` the growth rate is close to the largest one. -/
theorem exists_near {δ : ℝ} (hδ : 0 < δ) : ∃ ε : ℝ, 0 < ε ∧ ∀ u w : ℂ, ‖u‖ < ε →
    |w.re| ≤ u.re → ‖w - (5 * Real.pi / 3 : ℝ) * I‖ < ε → topRate - δ < rateC u w := by
  have h := continuousOn_rateC (0, ((5 * Real.pi / 3 : ℝ) : ℂ) * I) ⟨by simp, by simp⟩
  obtain ⟨ε, hε, hu⟩ := Metric.continuousWithinAt_iff.1 h δ hδ
  refine ⟨min ε 1, lt_min hε one_pos, fun u w h1 h2 h3 => ?_⟩
  have h1' := h1.trans_le (min_le_left _ _)
  have h5 := hu (x := (u, w)) ⟨(h1.trans_le (min_le_right _ _)).le, h2⟩ (by
    rw [Prod.dist_eq, max_lt_iff]
    exact ⟨by simpa using h1', by rw [dist_eq_norm]; exact h3.trans_le (min_le_left _ _)⟩)
  rw [Real.dist_eq, rateC_zero_top] at h5
  have := (abs_lt.1 h5).1
  linarith

end MathlibExt.MurakamiYokota
