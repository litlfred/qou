import QOU.Transcendental.BraidsAndKnots.RationalAssociator.ZetaCoefficients
import QOU.Transcendental.MathlibExt.MultipleZetaSum

/-!
# `ZetaCoefficients`, step 2 of 4: `coeff_two_sq`

Split from `QOU.Transcendental.BraidsAndKnots.RationalAssociator.ZetaCoefficients` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 coeff_two_sq
-/


namespace QOU.BraidsAndKnots.RationalAssociator.ZetaCoefficients

open Real MZV


/-- `1/1152 = ½ (ζ(2)/(2π)²)²`. -/
theorem coeff_two_sq : ((1 / 1152 : ℚ) : ℝ) = (mzv [2] / (2 * π) ^ 2) ^ 2 / 2 := by
  rw [mzv_singleton_two]; field_simp; push_cast; ring


end QOU.BraidsAndKnots.RationalAssociator.ZetaCoefficients
