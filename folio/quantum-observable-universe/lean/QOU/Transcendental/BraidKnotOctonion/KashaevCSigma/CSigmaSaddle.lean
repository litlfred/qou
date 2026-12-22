import QOU.Transcendental.BraidKnotOctonion.KashaevCSigma.StirlingMulGaussWidth
import QOU.Transcendental.BraidKnotOctonion.KashaevCSigma

/-!
# `KashaevCSigma`, step 3 of 8: `cSigma_saddle`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevCSigma` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cSigma_saddle
-/

namespace QOU.Knot.FigureEightVolume

open Real

/-- `c_σ(5π/6) = 1/√√3 = 3^{−1/4}`. -/
theorem cSigma_saddle : cSigma (5 * π / 6) = 1 / Real.sqrt (Real.sqrt 3) := by
  unfold cSigma
  rw [cot_five_pi_div_six, sin_five_pi_div_six, abs_neg,
    abs_of_nonneg (Real.sqrt_nonneg 3)]
  norm_num

end QOU.Knot.FigureEightVolume
