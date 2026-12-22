import QOU.Transcendental.QCalculus.CanonicalProductGrowth.DifferentiableCanonicalProduct

/-!
# `CanonicalProductGrowth`, step 10 of 14: `summable_rpow_neg_of_summable_inv_pow`

Split from `QOU.Transcendental.QCalculus.CanonicalProductGrowth` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 summable_rpow_neg_of_summable_inv_pow
-/

namespace QOU.Mathlib.CanonicalProductGrowth

open HadamardFactorization
open WeierstrassFactorEstimate (expSumR re_expSum_le)

/-- The repository's summability form: `1 / ‖aₙ‖^{p+1}` summable is the case
    `σ = p + 1`. -/
theorem summable_rpow_neg_of_summable_inv_pow {a : ℕ → ℂ} (p : ℕ)
    (hsum : Summable (fun n => 1 / ‖a n‖ ^ (p + 1))) :
    Summable (fun n => ‖a n‖ ^ (-((p : ℝ) + 1))) := by
  refine hsum.congr fun n => ?_
  rw [Real.rpow_neg (norm_nonneg _), one_div]
  congr 1
  rw [← Real.rpow_natCast]; push_cast; ring_nf

end QOU.Mathlib.CanonicalProductGrowth
