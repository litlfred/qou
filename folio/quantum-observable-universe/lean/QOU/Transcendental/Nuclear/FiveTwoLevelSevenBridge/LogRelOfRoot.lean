import QOU.Transcendental.Nuclear.FiveTwoLevelSevenBridge
import QOU.Transcendental.Nuclear.FiveTwoTransport
import QOU.Core.FiveTwoLevelSevenBridge

/-!
# `FiveTwoLevelSevenBridge`, step 2 of 6: `log_rel_of_root`

Split from `QOU.Transcendental.Nuclear.FiveTwoLevelSevenBridge` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 log_rel_of_root
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex

/-- **The log relation at a root.** `Real.log` is even in Mathlib, so this is the
statement for `|y|` and `|1+y|` without writing the bars.

⚠ No `y ≠ 0`. A first version carried it and Lean flagged it unused — correctly:
`Real.log_pow` is unconditional (Mathlib's `Real.log 0 = 0` makes it so), and the
two nonvanishing hypotheses `Real.log_mul` needs are exactly `hy1` and `h1y`.
`y = 0` is excluded by `hy` anyway (it would give `−1 = 0`), so dropping the
bound costs nothing and removes a hypothesis every caller was discharging. The
fourth unused-hypothesis warning in this lane to carry a real simplification. -/
theorem log_rel_of_root {y : ℝ} (hy : y ^ 3 + 2 * y ^ 2 - y - 1 = 0)
    (hy1 : 1 + y ≠ 0) (h1y : (1 : ℝ) - y ≠ 0) :
    2 * Real.log y = 2 * Real.log (1 + y) + Real.log (1 - y) := by
  have h := congrArg Real.log (sq_eq_of_root hy)
  rw [Real.log_pow, Real.log_mul (pow_ne_zero 2 hy1) h1y, Real.log_pow] at h
  push_cast at h
  linarith
end QOU.QBeta.FiveTwoDeformedSaddle
