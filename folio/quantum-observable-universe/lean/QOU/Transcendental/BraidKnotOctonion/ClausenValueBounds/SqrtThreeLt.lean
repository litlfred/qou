import QOU.Transcendental.BraidKnotOctonion.ClausenValueBounds.SqrtThreeGt

/-!
# `ClausenValueBounds`, step 8 of 10: `sqrt_three_lt`

Split from `QOU.Transcendental.BraidKnotOctonion.ClausenValueBounds` so that each module carries one archimedean statement (strangler
lane, per-theorem audit). The overview is in the root file. Names and namespaces are
unchanged.
-/

namespace QOU.Knot

open Real

theorem sqrt_three_lt : Real.sqrt 3 < (17320509 : ℝ) / 10 ^ 7 := by
  nlinarith [Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 3), Real.sqrt_nonneg 3]

end QOU.Knot
