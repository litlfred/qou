import QOU.Transcendental.MathlibExt.GaussianTiltedSum.AbsTsumTiltedGaussianSubLe
import QOU.Transcendental.MathlibExt.GaussianThetaBound

/-!
# `GaussianTiltedSum`, step 4 of 5: `sum_le_tsum_tilted_gaussian`

Split from `QOU.Transcendental.MathlibExt.GaussianTiltedSum` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 sum_le_tsum_tilted_gaussian
-/


namespace MathlibExt

open Real


/-- Any finite part of the tilted sum is at most the whole — the free half of
the window-versus-`ℤ` comparison.  (The other half needs a tail bound.) -/
theorem sum_le_tsum_tilted_gaussian {a L : ℝ} (ha : 0 < a) (s : Finset ℤ) :
    ∑ n ∈ s, Real.exp (-a * (n : ℝ) ^ 2 + 2 * L * (n : ℝ))
      ≤ ∑' n : ℤ, Real.exp (-a * (n : ℝ) ^ 2 + 2 * L * (n : ℝ)) :=
  (summable_tilted_gaussian ha).sum_le_tsum s (fun _ _ => (Real.exp_pos _).le)


end MathlibExt
