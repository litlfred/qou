import QOU.Transcendental.RpowSqrtHelpers.RealLtSqrtOfSqLt
import MathlibExt.Core
import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
# `RpowSqrtHelpers`, step 4 of 6: `Real.sqrt_lt_of_lt_sq`

Split from `QOU.Transcendental.RpowSqrtHelpers` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 Real.sqrt_lt_of_lt_sq
-/

namespace QOU.MathlibExt
open _root_.MathlibExt

/-- **Bracketing helper**: if `0 ≤ x` and `x < a^2`, then
    `Real.sqrt x < a` (assuming `0 ≤ a`). -/
theorem Real.sqrt_lt_of_lt_sq (a x : ℝ) (ha : 0 ≤ a) (hx : 0 ≤ x)
    (hsq : x < a^2) :
    Real.sqrt x < a := by
  have hax : a = Real.sqrt (a^2) := by
    rw [Real.sqrt_sq ha]
  rw [hax]
  exact Real.sqrt_lt_sqrt hx hsq
end QOU.MathlibExt
