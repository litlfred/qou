import QOU.Transcendental.BraidKnotOctonion.LogSineSmoothPart.IntervalIntegrablePhi
import QOU.Transcendental.BraidKnotOctonion.LogSineSmoothPart

/-!
# `LogSineSmoothPart`, step 6 of 10: `phiExt_zero`

Split from `QOU.Transcendental.BraidKnotOctonion.LogSineSmoothPart` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 phiExt_zero
-/

namespace QOU.Knot.FigureEightVolume

open Real

@[simp] theorem phiExt_zero (h : ℝ) : phiExt h 0 = Real.log 2 := by
  simp [phiExt]

end QOU.Knot.FigureEightVolume
