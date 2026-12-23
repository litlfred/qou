import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.Defs

/-! Step of `QOU.Transcendental.MathlibExt.TwoPowerCurveArea`: `continuousOn_LiTwo`. -/

namespace TwoPowerCurve

open Filter Set Real MeasureTheory
open scoped Topology
open _root_.QPochhammer

theorem continuousOn_LiTwo : ContinuousOn LiTwo (Icc 0 1) := by
  unfold LiTwo
  refine continuousOn_tsum (u := fun k : ℕ => 1 / ((k : ℝ) + 1) ^ 2) (fun k => by fun_prop) ?_ ?_
  · have := (summable_nat_add_iff 1).mpr (Real.summable_one_div_nat_pow.mpr (one_lt_two))
    simpa using this
  · intro k x hx
    rw [Real.norm_eq_abs, abs_of_nonneg (by have := hx.1; positivity)]
    exact div_le_div_of_nonneg_right (pow_le_one₀ hx.1 hx.2) (by positivity)

end TwoPowerCurve
