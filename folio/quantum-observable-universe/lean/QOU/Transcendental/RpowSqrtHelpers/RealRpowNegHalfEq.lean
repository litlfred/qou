import QOU.Transcendental.RpowSqrtHelpers.RealRpowHalfEqSqrt
import MathlibExt.Core
import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
# `RpowSqrtHelpers`, step 2 of 6: `Real.rpow_neg_half_eq`

Split from `QOU.Transcendental.RpowSqrtHelpers` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 Real.rpow_neg_half_eq
-/

namespace QOU.MathlibExt
open _root_.MathlibExt

/-- For `x > 0`, `x^(-(1/2) : ℝ) = 1 / Real.sqrt x`. -/
theorem Real.rpow_neg_half_eq (x : ℝ) (hx : 0 < x) :
    x ^ (-(1/2 : ℝ)) = 1 / Real.sqrt x := by
  rw [Real.rpow_neg hx.le, Real.rpow_half_eq_sqrt x, one_div]
end QOU.MathlibExt
