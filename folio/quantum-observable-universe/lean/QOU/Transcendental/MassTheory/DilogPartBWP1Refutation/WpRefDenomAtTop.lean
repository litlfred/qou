import QOU.Transcendental.MassTheory.DilogPartBWP1Refutation.OneLtQSeq

/-!
# `DilogPartBWP1Refutation`, step 7 of 24: `wpRef_denom_atTop`

Split from `QOU.Transcendental.MassTheory.DilogPartBWP1Refutation` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartBWP1Refutation.lean`.

Archimedean step: T2 wpRef_denom_atTop
-/

namespace QOU.Archimedean

open Filter Topology

variable {x : ℝ}
/-- The denominator `m + e^{−m} → ∞`. -/
theorem wpRef_denom_atTop :
    Tendsto (fun m : ℕ => (m : ℝ) + Real.exp (-(m : ℝ))) atTop atTop := by
  refine tendsto_atTop_mono (fun m => ?_) (tendsto_natCast_atTop_atTop (R := ℝ))
  have := (Real.exp_pos (-(m : ℝ))).le; linarith

end QOU.Archimedean
