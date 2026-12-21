import QOU.Transcendental.BraidsAndKnots.RationalAssociator.ZetaCoefficients.CoeffTwoSq
import QOU.Transcendental.MathlibExt.MultipleZetaSum

/-!
# `ZetaCoefficients`, step 3 of 4: `coeff_four`

Split from `QOU.Transcendental.BraidsAndKnots.RationalAssociator.ZetaCoefficients` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 coeff_four
-/


namespace QOU.BraidsAndKnots.RationalAssociator.ZetaCoefficients

open Real MZV


/-- `1/1440 = ζ(4)/(2π)⁴`. -/
theorem coeff_four : ((1 / 1440 : ℚ) : ℝ) = mzv [4] / (2 * π) ^ 4 := by
  rw [mzv_singleton_four]; field_simp; push_cast; ring


end QOU.BraidsAndKnots.RationalAssociator.ZetaCoefficients
