import QOU.Transcendental.BraidKnotOctonion.LogSineSmoothPart.PhiLeLogTwo
import QOU.Transcendental.BraidKnotOctonion.LogSineSmoothPart

/-!
# `LogSineSmoothPart`, step 5 of 10: `intervalIntegrable_phi`

Split from `QOU.Transcendental.BraidKnotOctonion.LogSineSmoothPart` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 intervalIntegrable_phi
-/

namespace QOU.Knot.FigureEightVolume

open Real

/-- `φ` is interval-integrable everywhere: both halves are, unconditionally
    (`intervalIntegrable_log'` covers the singularity at `0`). -/
theorem intervalIntegrable_phi (a b : ℝ) :
    IntervalIntegrable phi MeasureTheory.volume a b := by
  unfold phi
  exact (intervalIntegrable_log_two_sin a b).sub
    intervalIntegral.intervalIntegrable_log'

end QOU.Knot.FigureEightVolume
