import QOU.Transcendental.Nuclear.DLadderRadiusAlgebraicity.CbrtTwoSq
import QOU.Transcendental.Nuclear.DLadderRadiusAlgebraicity

/-!
# `DLadderRadiusAlgebraicity`, step 7 of 11: `utilde_at_cbrt_two`

Split from `QOU.Transcendental.Nuclear.DLadderRadiusAlgebraicity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 utilde_at_cbrt_two
-/

namespace QOU.QBeta.DLadderRadiusAlgebraicity

open Real

/-- **The fold value in closed form:** `ũ(2^{1/3}) = −(2^{2/3} − 1)^{3/2}`
(numerically `−0.4501964644…`, row 3 of the `|ũ|` singularity inventory). -/
theorem utilde_at_cbrt_two :
    utilde ((2:ℝ) ^ ((1:ℝ) / 3))
      = -(((2:ℝ) ^ ((2:ℝ) / 3) - 1) * Real.sqrt ((2:ℝ) ^ ((2:ℝ) / 3) - 1)) := by
  have h := utilde_at_fold one_lt_cbrt_two cbrt_two_cube
  rwa [cbrt_two_sq] at h

end QOU.QBeta.DLadderRadiusAlgebraicity
