import QOU.Transcendental.MathlibExt.OneLoopPrefactorInvariance.GoldenQuantumDimension
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Data.Complex.Basic

/-!
# `OneLoopPrefactorInvariance`, step 3 of 9: `keystone_core_identity`

Split from `QOU.Transcendental.MathlibExt.OneLoopPrefactorInvariance` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 keystone_core_identity
-/

namespace OneLoopPrefactorInvariance
open Real

/-- The keystone's core `ℚ(√5)` identity, `(10 − 2√5)(10 + 2√5) = 80`. -/
theorem keystone_core_identity :
    (10 - 2 * Real.sqrt 5) * (10 + 2 * Real.sqrt 5) = 80 := by
  have h : Real.sqrt 5 ^ 2 = 5 := Real.sq_sqrt (by norm_num)
  nlinarith [h]
end OneLoopPrefactorInvariance
