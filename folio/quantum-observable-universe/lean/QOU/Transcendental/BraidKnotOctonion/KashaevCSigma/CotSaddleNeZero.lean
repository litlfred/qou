import QOU.Transcendental.BraidKnotOctonion.KashaevCSigma.CSigmaSaddle
import QOU.Transcendental.BraidKnotOctonion.KashaevCSigma

/-!
# `KashaevCSigma`, step 4 of 8: `cot_saddle_ne_zero`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevCSigma` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cot_saddle_ne_zero
-/

namespace QOU.Knot.FigureEightVolume

open Real

/-- The saddle's cotangent is nonzero — what `cSigma_sq_mul_abs_cot` needs. -/
theorem cot_saddle_ne_zero :
    Real.cos (5 * π / 6) / Real.sin (5 * π / 6) ≠ 0 := by
  rw [cot_five_pi_div_six]
  have : (0 : ℝ) < Real.sqrt 3 := Real.sqrt_pos.mpr (by norm_num)
  linarith

end QOU.Knot.FigureEightVolume
