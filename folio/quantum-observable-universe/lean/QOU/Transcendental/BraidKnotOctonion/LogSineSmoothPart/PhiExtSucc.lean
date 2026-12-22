import QOU.Transcendental.BraidKnotOctonion.LogSineSmoothPart.PhiExtZero
import QOU.Transcendental.BraidKnotOctonion.LogSineSmoothPart

/-!
# `LogSineSmoothPart`, step 7 of 10: `phiExt_succ`

Split from `QOU.Transcendental.BraidKnotOctonion.LogSineSmoothPart` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 phiExt_succ
-/

namespace QOU.Knot.FigureEightVolume

open Real

theorem phiExt_succ (h : ℝ) (j : ℕ) :
    phiExt h (j + 1) = phi (((j : ℝ) + 1) * h) := by
  simp [phiExt]

end QOU.Knot.FigureEightVolume
