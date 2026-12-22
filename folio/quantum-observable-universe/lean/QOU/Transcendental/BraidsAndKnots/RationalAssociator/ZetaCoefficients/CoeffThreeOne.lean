import QOU.Transcendental.BraidsAndKnots.RationalAssociator.ZetaCoefficients.CoeffFour
import QOU.Transcendental.MathlibExt.MultipleZetaSum

/-!
# `ZetaCoefficients`, step 4 of 4: `coeff_three_one`

Split from `QOU.Transcendental.BraidsAndKnots.RationalAssociator.ZetaCoefficients` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 coeff_three_one
-/


namespace QOU.BraidsAndKnots.RationalAssociator.ZetaCoefficients

open Real MZV


/-- `1/5760 = ζ(3, 1)/(2π)⁴`. -/
theorem coeff_three_one : ((1 / 5760 : ℚ) : ℝ) = mzv [3, 1] / (2 * π) ^ 4 := by
  rw [mzv_three_one]; field_simp; push_cast; ring


end QOU.BraidsAndKnots.RationalAssociator.ZetaCoefficients
