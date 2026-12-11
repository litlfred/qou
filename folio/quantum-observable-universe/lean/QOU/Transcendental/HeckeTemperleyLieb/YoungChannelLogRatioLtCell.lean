import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith

set_option autoImplicit false

/-!
# Young-Channel Sub-Cell Upper Bound (`ln((q² + q⁻²)/2) < 2 ln q` for `q > 1`)

Split from `QOU.Transcendental.HeckeTemperleyLieb.YoungChannelVertex` (`qou-dk7p` / `qou-tnz0`).

Archimedean step: T3 log_ratio_lt_cell
-/

namespace QOU.QBeta.YoungChannelVertex

/-- For `q > 1`, `ln((q² + q⁻²)/2) < 2 * ln q`. -/
theorem log_ratio_lt_cell (q : ℝ) (hq : 1 < q) :
    Real.log ((q ^ 2 + q⁻¹ ^ 2) / 2) < 2 * Real.log q := by
  have hq0 : 0 < q := by linarith
  rw [show 2 * Real.log q = Real.log (q ^ 2) by rw [Real.log_pow]; norm_num]
  apply Real.log_lt_log (by positivity)
  have hqi : q⁻¹ < q := by
    have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
    linarith
  have hqi0 : 0 < q⁻¹ := inv_pos.mpr hq0
  nlinarith [mul_lt_mul hqi hqi.le hqi0 hq0.le]

end QOU.QBeta.YoungChannelVertex
