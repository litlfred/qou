import QOU.Transcendental.BraidKnotOctonion.ClausenValueBounds.S24Eq

/-!
# `ClausenValueBounds`, step 7 of 10: `sqrt_three_gt`

Split from `QOU.Transcendental.BraidKnotOctonion.ClausenValueBounds` so that each module carries one archimedean statement (strangler
lane, per-theorem audit). The overview is in the root file. Names and namespaces are
unchanged.
-/

namespace QOU.Knot

open Real

theorem sqrt_three_gt : ((17320508 : ℝ) / 10 ^ 7) < Real.sqrt 3 := by
  nlinarith [Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 3), Real.sqrt_nonneg 3]

end QOU.Knot
