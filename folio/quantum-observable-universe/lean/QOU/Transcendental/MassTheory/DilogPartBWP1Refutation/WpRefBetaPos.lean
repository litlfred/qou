import QOU.Transcendental.MassTheory.DilogPartBWP1Refutation.WpRefTPos

/-!
# `DilogPartBWP1Refutation`, step 5 of 24: `wpRefBeta_pos`

Split from `QOU.Transcendental.MassTheory.DilogPartBWP1Refutation` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartBWP1Refutation.lean`.

Archimedean step: T3 wpRefBeta_pos
-/

namespace QOU.Archimedean

open Filter Topology

variable {x : ℝ}
theorem wpRefBeta_pos (hx0 : 0 < x) (hx1 : x < 1) (m : ℕ) : 0 < wpRefBeta x m := by
  unfold wpRefBeta
  have := Real.exp_pos (-(m : ℝ))
  exact div_pos (mul_pos (wpRefL_pos hx0 hx1) this) (wpRef_denom_pos m)

end QOU.Archimedean
