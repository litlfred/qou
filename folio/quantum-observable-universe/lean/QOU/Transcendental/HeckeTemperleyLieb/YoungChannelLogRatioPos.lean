import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.Linarith

set_option autoImplicit false

/-!
# Young-Channel Split Positivity (`0 < ln((q² + q⁻²)/2)` for `q > 1`)

Split from `QOU.Transcendental.HeckeTemperleyLieb.YoungChannelVertex` (`qou-dk7p` / `qou-tnz0`).

Archimedean step: T3 log_ratio_pos
-/

namespace QOU.QBeta.YoungChannelVertex

/-- For `q > 1`, `0 < ln((q² + q⁻²)/2)`. -/
theorem log_ratio_pos (q : ℝ) (hq : 1 < q) : 0 < Real.log ((q ^ 2 + q⁻¹ ^ 2) / 2) := by
  apply Real.log_pos
  have hq0 : 0 < q := by linarith
  have hqi : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have hm : q * q⁻¹ = 1 := mul_inv_cancel₀ hq0.ne'
  nlinarith [sq_nonneg (q - q⁻¹), mul_pos (sub_pos.mpr hq) (sub_pos.mpr hqi)]

end QOU.QBeta.YoungChannelVertex
