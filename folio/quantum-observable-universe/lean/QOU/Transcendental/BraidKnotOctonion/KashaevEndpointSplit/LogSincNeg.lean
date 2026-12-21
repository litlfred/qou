import QOU.Transcendental.BraidKnotOctonion.KashaevEndpointSplit
import QOU.Transcendental.BraidKnotOctonion.KashaevReflectionTrapezoid

/-!
# `KashaevEndpointSplit`, step 2 of 3: `logSinc_neg`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevEndpointSplit` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 logSinc_neg
-/


namespace QOU.Knot.FigureEightVolume

open Real


/-- **`logSinc` is even.**  Hence every odd derivative vanishes at `0`, which is
why the Euler–Maclaurin expansion of `∑ logSinc(jh)` has no `h`-order endpoint
contribution at the left end — the reason the split works. -/
theorem logSinc_neg (x : ℝ) : logSinc (-x) = logSinc x := by
  simp [logSinc, Real.sin_neg, Real.log_neg_eq_log]


end QOU.Knot.FigureEightVolume
