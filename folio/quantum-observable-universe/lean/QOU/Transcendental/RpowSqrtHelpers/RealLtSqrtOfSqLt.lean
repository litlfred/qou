import QOU.Transcendental.RpowSqrtHelpers.RealRpowNegHalfEq
import MathlibExt.Core
import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
# `RpowSqrtHelpers`, step 3 of 6: `Real.lt_sqrt_of_sq_lt`

Split from `QOU.Transcendental.RpowSqrtHelpers` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 Real.lt_sqrt_of_sq_lt
-/

namespace QOU.MathlibExt
open _root_.MathlibExt

/-- **Bracketing helper**: if `a > 0` and `a^2 < x`, then
    `a < Real.sqrt x`. Lifted from `Real.sqrt_lt_sqrt` with the
    `Real.sqrt_sq` simplification baked in. -/
theorem Real.lt_sqrt_of_sq_lt (a x : ℝ) (ha : 0 ≤ a) (hsq : a^2 < x) :
    a < Real.sqrt x := by
  have hax : a = Real.sqrt (a^2) := by
    rw [Real.sqrt_sq ha]
  rw [hax]
  exact Real.sqrt_lt_sqrt (by positivity) hsq
end QOU.MathlibExt
