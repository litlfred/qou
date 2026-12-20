import QOU.Transcendental.QCalculus.CanonicalProductGrowth.EventuallyLeNorm

/-!
# `CanonicalProductGrowth`, step 7 of 14: `norm_div_rpow`

Split from `QOU.Transcendental.QCalculus.CanonicalProductGrowth` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 norm_div_rpow
-/

namespace QOU.Mathlib.CanonicalProductGrowth

open HadamardFactorization
open WeierstrassFactorEstimate (expSumR re_expSum_le)

/-- `‖z / aₙ‖^σ = ‖z‖^σ · ‖aₙ‖^{-σ}`. -/
theorem norm_div_rpow (z b : ℂ) (σ : ℝ) :
    ‖z / b‖ ^ σ = ‖z‖ ^ σ * ‖b‖ ^ (-σ) := by
  rw [norm_div, Real.div_rpow (norm_nonneg _) (norm_nonneg _),
    Real.rpow_neg (norm_nonneg _), div_eq_mul_inv]

end QOU.Mathlib.CanonicalProductGrowth
