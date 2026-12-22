import QOU.Transcendental.QCalculus.CanonicalProductGrowth.SummableRpowNegOfSummableInvPow

/-!
# `CanonicalProductGrowth`, step 11 of 14: `differentiable_canonicalProduct_of_summable_inv_pow`

Split from `QOU.Transcendental.QCalculus.CanonicalProductGrowth` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 differentiable_canonicalProduct_of_summable_inv_pow
-/

namespace QOU.Mathlib.CanonicalProductGrowth

open HadamardFactorization
open WeierstrassFactorEstimate (expSumR re_expSum_le)

/-- **The canonical product is entire** (repository form of the hypothesis). -/
theorem differentiable_canonicalProduct_of_summable_inv_pow {a : ℕ → ℂ} (p : ℕ)
    (ha : ∀ n, a n ≠ 0) (hsum : Summable (fun n => 1 / ‖a n‖ ^ (p + 1))) :
    Differentiable ℂ (fun z => ∏' n, weierstrassFactor p (z / a n)) :=
  differentiable_canonicalProduct p ha (by positivity) le_rfl
    (summable_rpow_neg_of_summable_inv_pow p hsum)

end QOU.Mathlib.CanonicalProductGrowth
