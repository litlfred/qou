import QOU.Transcendental.BraidKnotOctonion.FigureEightVolume.KashaevEqEvalRoot

/-!
# `FigureEightVolume`, step 6 of 12: `factor_nonneg`

Split from `QOU.Transcendental.BraidKnotOctonion.FigureEightVolume` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FigureEightVolume.lean`.

Archimedean step: T3 factor_nonneg
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- Each factor `2 - 2·cos x ≥ 0` (since `cos x ≤ 1`). -/
theorem factor_nonneg (x : ℝ) : 0 ≤ 2 - 2 * Real.cos x := by
  have h := Real.cos_le_one x; linarith

end QOU.Knot.FigureEightVolume
