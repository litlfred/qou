import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Young-Channel Quadratic Upper Bound (`ln((q² + q⁻²)/2) ≤ (q - q⁻¹)²/2` for `q > 0`)

Split from `QOU.Transcendental.HeckeTemperleyLieb.YoungChannelVertex` (`qou-dk7p` / `qou-tnz0`).

Archimedean step: T3 log_ratio_le
-/

namespace QOU.QBeta.YoungChannelVertex

/-- For `q > 0`, `ln((q² + q⁻²)/2) ≤ (q - q⁻¹)²/2`. -/
theorem log_ratio_le (q : ℝ) (hq : 0 < q) :
    Real.log ((q ^ 2 + q⁻¹ ^ 2) / 2) ≤ (q - q⁻¹) ^ 2 / 2 := by
  have hm : q * q⁻¹ = 1 := mul_inv_cancel₀ hq.ne'
  have heq : (q ^ 2 + q⁻¹ ^ 2) / 2 = (q - q⁻¹) ^ 2 / 2 + 1 := by
    have : (q - q⁻¹) ^ 2 = q ^ 2 + q⁻¹ ^ 2 - 2 * (q * q⁻¹) := by ring
    rw [this, hm]; ring
  rw [heq]
  have := Real.log_le_sub_one_of_pos (show 0 < (q - q⁻¹) ^ 2 / 2 + 1 by positivity)
  linarith

end QOU.QBeta.YoungChannelVertex
