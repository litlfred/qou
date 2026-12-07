import QOU.Transcendental.MassTheory.DilogPartBWP1Refutation.WpRefLPos

/-!
# `DilogPartBWP1Refutation`, step 2 of 24: `log_eq_neg_wpRefL`

Split from `QOU.Transcendental.MassTheory.DilogPartBWP1Refutation` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartBWP1Refutation.lean`.

Archimedean step: T3 log_eq_neg_wpRefL
-/

namespace QOU.Archimedean

open Filter Topology

variable {x : ℝ}
/-- `log x = − L`. -/
theorem log_eq_neg_wpRefL (hx0 : 0 < x) : Real.log x = - wpRefL x := by
  unfold wpRefL
  rw [one_div, Real.log_inv, neg_neg]

end QOU.Archimedean
