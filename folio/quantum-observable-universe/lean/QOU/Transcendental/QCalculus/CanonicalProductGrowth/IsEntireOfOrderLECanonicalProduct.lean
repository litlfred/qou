import QOU.Transcendental.QCalculus.CanonicalProductGrowth.NormCanonicalProductLe

/-!
# `CanonicalProductGrowth`, step 14 of 14: `isEntireOfOrderLE_canonicalProduct`

Split from `QOU.Transcendental.QCalculus.CanonicalProductGrowth` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 isEntireOfOrderLE_canonicalProduct
-/

namespace QOU.Mathlib.CanonicalProductGrowth

open HadamardFactorization
open WeierstrassFactorEstimate (expSumR re_expSum_le)

/-- **Borel's theorem.** Under the hypotheses of `norm_canonicalProduct_le`, the
    canonical product is entire of order `≤ σ`. -/
theorem isEntireOfOrderLE_canonicalProduct {a : ℕ → ℂ} (p : ℕ) {σ : ℝ}
    (ha : ∀ n, a n ≠ 0) (hσ0 : 0 < σ) (hpσ : (p : ℝ) ≤ σ) (hσp : σ ≤ (p : ℝ) + 1)
    (hs : Summable (fun n => ‖a n‖ ^ (-σ))) :
    IsEntireOfOrderLE (fun z => ∏' n, weierstrassFactor p (z / a n)) σ := by
  refine ⟨differentiable_canonicalProduct p ha hσ0 hσp hs,
    1, growthConst p σ * (∑' n, ‖a n‖ ^ (-σ)) + 1, ?_, ?_⟩
  · have hK := one_le_growthConst p hσ0
    have hS : 0 ≤ ∑' n, ‖a n‖ ^ (-σ) :=
      tsum_nonneg fun n => Real.rpow_nonneg (norm_nonneg _) _
    have : 0 ≤ growthConst p σ * (∑' n, ‖a n‖ ^ (-σ)) := by positivity
    linarith
  · intro z
    have hz : 0 ≤ ‖z‖ ^ σ := Real.rpow_nonneg (norm_nonneg _) _
    calc ‖∏' n, weierstrassFactor p (z / a n)‖
        ≤ Real.exp (growthConst p σ * (∑' n, ‖a n‖ ^ (-σ)) * ‖z‖ ^ σ) :=
          norm_canonicalProduct_le p ha hσ0 hpσ hσp hs z
      _ ≤ 1 * Real.exp ((growthConst p σ * (∑' n, ‖a n‖ ^ (-σ)) + 1) * ‖z‖ ^ σ) := by
          rw [one_mul]
          apply Real.exp_le_exp.mpr
          nlinarith

end QOU.Mathlib.CanonicalProductGrowth
