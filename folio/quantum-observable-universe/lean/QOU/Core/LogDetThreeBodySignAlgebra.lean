import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# Algebraic half of `QOU.Transcendental.MassTheory.LogDetThreeBodySign`

Per-theorem strangler (shard S2): the declarations below are algebraic (no limit, no
analytic function, no completion) and were moved out of `QOU.Transcendental.MassTheory.LogDetThreeBodySign`
unchanged, in the same namespace, so every downstream name still resolves.
-/

namespace QOU.MassTheory.LogDetThreeBodySign

theorem det_ratio_lt (r : ℝ) (hr : 0 < r) : (1 + 3 * r) ^ 2 < (1 + 2 * r) ^ 3 := by
  nlinarith [sq_nonneg r, mul_pos hr hr, mul_pos (mul_pos hr hr) hr]

end QOU.MassTheory.LogDetThreeBodySign

