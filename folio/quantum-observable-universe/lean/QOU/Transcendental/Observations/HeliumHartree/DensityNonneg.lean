import QOU.Transcendental.Observations.HeliumHartree.IntegrableRadial

/-!
# `HeliumHartree`, step 3 of 10: `density_nonneg`

Split from `QOU.Transcendental.Observations.HeliumHartree` so that each module carries one archimedean step.
The file's overview is in `HeliumHartree.lean`. Statement and proof unchanged.

Archimedean step: T3 density_nonneg
-/

open MeasureTheory Set Real Module
namespace QOU.Observations.HeliumHartree
open QOU.Nuclear.FccBallCoulombLimit.Newton QOU.Observations.HeliumScaleBalance
  QOU.Observations.RydbergContentLadder
variable {c : ℝ}

theorem density_nonneg (hc : 0 < c) (r : ℝ) : 0 ≤ density c r := by unfold density; positivity

end QOU.Observations.HeliumHartree
