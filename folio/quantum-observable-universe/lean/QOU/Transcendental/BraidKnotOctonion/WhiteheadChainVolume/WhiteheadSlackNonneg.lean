import QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume.WhiteheadFunctionalQuarter

/-!
# `WhiteheadChainVolume`, step 2 of 6: `whiteheadSlack_nonneg`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 whiteheadSlack_nonneg
-/


namespace QOU.Knot.FigureEightVolume

open Real


theorem whiteheadSlack_nonneg (N : ℕ) : 0 ≤ whiteheadSlack N := by
  unfold whiteheadSlack
  have h1 : (0:ℝ) ≤ π / (2 * N) := by positivity
  have h2 : (0:ℝ) ≤ Real.log 2 := Real.log_nonneg (by norm_num)
  nlinarith [abs_nonneg (clausen (π - π / N)),
    abs_nonneg (Real.log (2 * Real.sin (π / (2 * N)))),
    mul_nonneg h1 (add_nonneg (abs_nonneg
      (Real.log (2 * Real.sin (π / (2 * N))))) h2)]


end QOU.Knot.FigureEightVolume
