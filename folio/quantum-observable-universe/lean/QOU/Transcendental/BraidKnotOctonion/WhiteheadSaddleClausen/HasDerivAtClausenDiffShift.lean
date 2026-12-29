import QOU.Transcendental.BraidKnotOctonion.WhiteheadSaddleClausen.ClausenDiffLe

/-!
# `WhiteheadSaddleClausen`, step 18 of 28: `hasDerivAt_clausen_diff_shift`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadSaddleClausen` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadSaddleClausen.lean`.

Archimedean step: T3 hasDerivAt_clausen_diff_shift
-/

namespace QOU.Knot.WhiteheadSaddle
open Real
open scoped Real

/-- Derivative of the shifted-Clausen difference for a general shift `s` on the
    interior of its domain. -/
theorem hasDerivAt_clausen_diff_shift {θ s : ℝ} (h0 : 0 < θ) (h2 : θ + s < 2 * π)
    (hs : 0 < s) :
    HasDerivAt (fun t => QOU.Knot.clausen t - QOU.Knot.clausen (t + s))
      (Real.log (2 * Real.sin ((θ + s) / 2)) - Real.log (2 * Real.sin (θ / 2))) θ := by
  have hd1 := QOU.Knot.hasDerivAt_clausen h0 (by linarith)
  have hshift : HasDerivAt (fun t : ℝ => t + s) 1 θ := (hasDerivAt_id θ).add_const s
  have hd2 := (QOU.Knot.hasDerivAt_clausen (θ := θ + s) (by linarith) h2).comp θ hshift
  have hcomb := hd1.sub (by simpa using hd2)
  convert hcomb using 1
  · funext t; simp only [Pi.sub_apply, Function.comp_apply, add_comm]
  · ring

end QOU.Knot.WhiteheadSaddle
