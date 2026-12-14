import QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume.AbsLogWhiteheadTermDeviation

/-!
# `WhiteheadChainVolume`, step 9 of 14: `continuous_whiteheadFunctional`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadChainVolume.lean`.

Archimedean step: T1 continuous_whiteheadFunctional
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-! ## Brick W5a — the continuum functional, its max, and the grid ceiling -/

/-- The Whitehead-chain continuum functional in the half-angle variable
    `y = kπ/N`:  `WF(y) = 2·clausen(2y) − 2·clausen(2y + π)` — the limit of
    the scaled log-term `(2π/N)·log S_{M,k}` along `k/N → y/π`, using
    `2Mπ/N → π` and `clausen π = 0`.  Simpler than the Borromean functional
    (no duplication step). -/
noncomputable def whiteheadFunctional (y : ℝ) : ℝ :=
  2 * clausen (2 * y) - 2 * clausen (2 * y + π)

theorem continuous_whiteheadFunctional : Continuous whiteheadFunctional := by
  have h1 : Continuous fun y : ℝ => clausen (2 * y) :=
    continuous_clausen.comp (continuous_const.mul continuous_id)
  have h2 : Continuous fun y : ℝ => clausen (2 * y + π) :=
    continuous_clausen.comp ((continuous_const.mul continuous_id).add
      continuous_const)
  exact (continuous_const.mul h1).sub (continuous_const.mul h2)

end QOU.Knot.FigureEightVolume
