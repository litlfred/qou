import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# `TwoLoopRunningInvariant`, archimedean step 1 of 3: `F_one_loop`

Split from `QOU.StandardModel.TwoLoopRunningInvariant` so that the algebraic step stays over a
commutative ring and each module here carries one archimedean step (`qou-lean-rules` §7e).
The overview is in `QOU/StandardModel/TwoLoopRunningInvariant.lean`.

Archimedean step: T2 F_one_loop
-/

namespace QOU.StandardModel.TwoLoopRunningInvariant

/-- The two-loop conjugating coordinate. -/
noncomputable def F (b0 b1 u : ℝ) : ℝ := u / b0 - b1 / b0 ^ 2 * Real.log (b0 * u + b1)

/-- `F` is the one-loop coordinate when the two-loop coefficient vanishes. -/
theorem F_one_loop (b0 u : ℝ) : F b0 0 u = u / b0 := by
  simp [F]

end QOU.StandardModel.TwoLoopRunningInvariant
