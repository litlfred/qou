import QOU.Transcendental.BraidKnotOctonion.WhiteheadSaddleClausen.GridptTendsto

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `WhiteheadSaddleClausen`, step 16 of 28: `hasDerivAt_clausen_diff`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadSaddleClausen` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadSaddleClausen.lean`.

Archimedean step: T3 hasDerivAt_clausen_diff
-/

namespace QOU.Knot.WhiteheadSaddle
open Real
open scoped Real

/-- Derivative of the van der Veen shifted-Clausen difference on `(0,π)`:
    `d/dθ [clausen θ − clausen(θ+π)] = log(2 sin((θ+π)/2)) − log(2 sin(θ/2))`. -/
theorem hasDerivAt_clausen_diff {θ : ℝ} (h0 : 0 < θ) (h2 : θ < π) :
    HasDerivAt (fun t => QOU.Knot.clausen t - QOU.Knot.clausen (t + π))
      (Real.log (2 * Real.sin ((θ + π) / 2)) - Real.log (2 * Real.sin (θ / 2))) θ := by
  have hpi := Real.pi_pos
  have hd1 := QOU.Knot.hasDerivAt_clausen h0 (by linarith)
  have hshift : HasDerivAt (fun s : ℝ => s + π) 1 θ := (hasDerivAt_id θ).add_const π
  have hd2 := (QOU.Knot.hasDerivAt_clausen (θ := θ + π) (by linarith) (by linarith)).comp θ hshift
  have hcomb := hd1.sub hd2
  exact hcomb.congr_deriv (by ring)

end QOU.Knot.WhiteheadSaddle
