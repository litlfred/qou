import QOU.Transcendental.MathlibExt.GaussianTiltedSum.SumLeTsumTiltedGaussian
import QOU.Transcendental.MathlibExt.GaussianThetaBound

/-!
# `GaussianTiltedSum`, step 5 of 5: `tsum_tilted_gaussian_pos`

Split from `QOU.Transcendental.MathlibExt.GaussianTiltedSum` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 tsum_tilted_gaussian_pos
-/


namespace MathlibExt

open Real


/-- The tilted sum is positive — needed to divide by it. -/
theorem tsum_tilted_gaussian_pos {a L : ℝ} (ha : 0 < a) :
    0 < ∑' n : ℤ, Real.exp (-a * (n : ℝ) ^ 2 + 2 * L * (n : ℝ)) := by
  have h0 := sum_le_tsum_tilted_gaussian (a := a) (L := L) ha {0}
  simp only [Finset.sum_singleton] at h0
  have : (0 : ℝ) < Real.exp (-a * ((0 : ℤ) : ℝ) ^ 2 + 2 * L * ((0 : ℤ) : ℝ)) :=
    Real.exp_pos _
  linarith


end MathlibExt
