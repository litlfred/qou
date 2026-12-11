import QOU.Transcendental.MassTheory.DilogPartBWP1Refutation.LogEqNegWpRefL

/-!
# `DilogPartBWP1Refutation`, step 3 of 24: `wpRef_denom_pos`

Split from `QOU.Transcendental.MassTheory.DilogPartBWP1Refutation` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartBWP1Refutation.lean`.

Archimedean step: T3 wpRef_denom_pos
-/

namespace QOU.Archimedean

open Filter Topology

variable {x : ℝ}
theorem wpRef_denom_pos (m : ℕ) : 0 < (m : ℝ) + Real.exp (-(m : ℝ)) := by
  have := Real.exp_pos (-(m : ℝ)); positivity

end QOU.Archimedean
