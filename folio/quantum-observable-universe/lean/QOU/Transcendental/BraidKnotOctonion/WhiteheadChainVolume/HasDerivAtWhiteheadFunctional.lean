import QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume.ContinuousWhiteheadFunctional

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `WhiteheadChainVolume`, step 10 of 14: `hasDerivAt_whiteheadFunctional`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadChainVolume.lean`.

Archimedean step: T3 hasDerivAt_whiteheadFunctional
-/

namespace QOU.Knot.FigureEightVolume
open Real

theorem hasDerivAt_whiteheadFunctional {y : ℝ} (h1 : 0 < y) (h2 : y < π / 2) :
    HasDerivAt whiteheadFunctional
      (-4 * Real.log (2 * Real.sin y)
        + 4 * Real.log (2 * Real.sin (y + π / 2))) y := by
  have hpi := Real.pi_pos
  have hc1 : HasDerivAt (fun y : ℝ => clausen (2 * y))
      (-Real.log (2 * Real.sin (2 * y / 2)) * 2) y := by
    have hd := hasDerivAt_clausen (θ := 2 * y) (by linarith) (by linarith)
    have hlin : HasDerivAt (fun y : ℝ => 2 * y) 2 y := by
      simpa using (hasDerivAt_id y).const_mul 2
    exact hd.comp y hlin
  have hc2 : HasDerivAt (fun y : ℝ => clausen (2 * y + π))
      (-Real.log (2 * Real.sin ((2 * y + π) / 2)) * 2) y := by
    have hd := hasDerivAt_clausen (θ := 2 * y + π) (by linarith) (by linarith)
    have hlin : HasDerivAt (fun y : ℝ => 2 * y + π) 2 y := by
      simpa using ((hasDerivAt_id y).const_mul 2).add_const π
    exact hd.comp y hlin
  have hsum := (hc1.const_mul (2:ℝ)).sub (hc2.const_mul (2:ℝ))
  refine hsum.congr_deriv ?_
  rw [show (2:ℝ) * y / 2 = y by ring,
    show ((2:ℝ) * y + π) / 2 = y + π / 2 by ring]
  ring

end QOU.Knot.FigureEightVolume
