import QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpConstant
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume.TendstoLogWhiteheadKashaevVol
import QOU.Transcendental.MathlibExt.RootsOfUnityProduct

/-!
# `WhiteheadSharpConstant`, step 2 of 5: `whiteheadDen_eq_sqrt`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpConstant` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `WhiteheadSharpConstant.lean`, which holds step 1.

Archimedean step: T3 whiteheadDen_eq_sqrt
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- **The half-product is `√N`.** For `N = 2M + 1`,
`∏_{j=1}^{M} 2 sin(jπ/N) = √N`: the Whitehead-chain denominator is exact. -/
theorem whiteheadDen_eq_sqrt (M : ℕ) :
    whiteheadDen (2 * M + 1) M = Real.sqrt ((2 * M + 1 : ℕ) : ℝ) := by
  have hpos := whiteheadDen_pos (N := 2 * M + 1) (M := M) (by omega)
  rw [← whiteheadDen_sq M, Real.sqrt_sq hpos.le]

end QOU.Knot.FigureEightVolume
