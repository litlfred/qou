import QOU.Transcendental.MathlibExt.DilogarithmArchimedeanLimit
import Mathlib.Analysis.Normed.Group.FunctionSeries

/-!
# `Li₂` is continuous on `[0, 1]`

Bean `qou-03lh`. The series `∑ xⁿ/n²` is dominated by `∑ 1/n²` on the whole closed interval,
so the end point `x = 1` is included.
-/

set_option autoImplicit false

namespace QOU.Archimedean

open _root_.QPochhammer

/-- `Li₂` is continuous on the closed unit interval. -/
-- Ref: [leitner2026] thm:dilogarithm-archimedean-limit
theorem continuousOn_LiTwo : ContinuousOn LiTwo (Set.Icc 0 1) := by
  have hs : Summable fun k : ℕ => (1 : ℝ) / ((k : ℝ) + 1) ^ 2 := by
    have h := (summable_nat_add_iff 1).2 (Real.summable_one_div_nat_pow.2 one_lt_two)
    simpa using h
  refine continuousOn_tsum (fun k => ?_) hs fun k x hx => ?_
  · exact ((continuous_id.pow _).div_const _).continuousOn
  · have h0 : 0 ≤ x ^ (k + 1) := pow_nonneg hx.1 _
    rw [Real.norm_eq_abs, abs_of_nonneg (by positivity)]
    exact div_le_div_of_nonneg_right (pow_le_one₀ hx.1 hx.2) (by positivity)

end QOU.Archimedean
