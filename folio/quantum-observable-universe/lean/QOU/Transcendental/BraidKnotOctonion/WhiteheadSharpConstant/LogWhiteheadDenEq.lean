import QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpConstant.WhiteheadDenEqSqrt
import QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpConstant
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume.TendstoLogWhiteheadKashaevVol
import QOU.Transcendental.MathlibExt.RootsOfUnityProduct

/-!
# `WhiteheadSharpConstant`, step 3 of 5: `log_whiteheadDen_eq`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpConstant` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `WhiteheadSharpConstant.lean`, which holds step 1.

Archimedean step: T2 log_whiteheadDen_eq
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- The term-log identity with the exact constant:
`log S_{M,k} = 2·(s_{k+M} − s_k) − ½·log N`, `N = 2M + 1`. -/
theorem log_whiteheadDen_eq (M : ℕ) :
    Real.log (whiteheadDen (2 * M + 1) M) = Real.log ((2 * M + 1 : ℕ) : ℝ) / 2 := by
  rw [whiteheadDen_eq_sqrt, Real.log_sqrt (by positivity)]

end QOU.Knot.FigureEightVolume
