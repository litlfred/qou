import QOU.Transcendental.QCalculus.CanonicalProductGrowth.MultipliableCanonicalProductRpow

/-!
# `CanonicalProductGrowth`, step 13 of 14: `norm_canonicalProduct_le`

Split from `QOU.Transcendental.QCalculus.CanonicalProductGrowth` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 norm_canonicalProduct_le
-/

namespace QOU.Mathlib.CanonicalProductGrowth

open HadamardFactorization
open WeierstrassFactorEstimate (expSumR re_expSum_le)

/-- **Borel's theorem (growth half).** If all `aₙ ≠ 0`, `0 < σ`, `p ≤ σ ≤ p + 1`
    and `∑ ‖aₙ‖^{-σ} < ∞`, then for every `z`
    `‖∏' n, Eₚ(z / aₙ)‖ ≤ exp (K · (∑' n, ‖aₙ‖^{-σ}) · ‖z‖^σ)`,
    `K = growthConst p σ`. -/
theorem norm_canonicalProduct_le {a : ℕ → ℂ} (p : ℕ) {σ : ℝ}
    (ha : ∀ n, a n ≠ 0) (hσ0 : 0 < σ) (hpσ : (p : ℝ) ≤ σ) (hσp : σ ≤ (p : ℝ) + 1)
    (hs : Summable (fun n => ‖a n‖ ^ (-σ))) (z : ℂ) :
    ‖∏' n, weierstrassFactor p (z / a n)‖
      ≤ Real.exp (growthConst p σ * (∑' n, ‖a n‖ ^ (-σ)) * ‖z‖ ^ σ) := by
  set K := growthConst p σ
  have hK : 0 ≤ K := (zero_le_one.trans (one_le_growthConst p hσ0))
  have hmult := multipliable_canonicalProduct_rpow p ha hσ0 hσp hs z
  have htend := (hmult.hasProd.tendsto_prod_nat).norm
  refine le_of_tendsto' htend fun N => ?_
  have hnn : ∀ n, 0 ≤ ‖a n‖ ^ (-σ) := fun n => Real.rpow_nonneg (norm_nonneg _) _
  calc ‖∏ i ∈ Finset.range N, weierstrassFactor p (z / a i)‖
      = ∏ i ∈ Finset.range N, ‖weierstrassFactor p (z / a i)‖ := norm_prod _ _
    _ ≤ ∏ i ∈ Finset.range N, Real.exp (K * ‖z / a i‖ ^ σ) :=
        Finset.prod_le_prod₀ (fun i _ => norm_nonneg _)
          (fun i _ => norm_weierstrassFactor_le_exp_rpow p hσ0 hpσ hσp _)
    _ = Real.exp (∑ i ∈ Finset.range N, K * ‖z / a i‖ ^ σ) := (Real.exp_sum _ _).symm
    _ ≤ Real.exp (K * (∑' n, ‖a n‖ ^ (-σ)) * ‖z‖ ^ σ) := by
        apply Real.exp_le_exp.mpr
        have hpart : ∑ i ∈ Finset.range N, ‖a i‖ ^ (-σ) ≤ ∑' n, ‖a n‖ ^ (-σ) :=
          hs.sum_le_tsum _ (fun n _ => hnn n)
        have hrw : ∑ i ∈ Finset.range N, K * ‖z / a i‖ ^ σ
            = K * ‖z‖ ^ σ * ∑ i ∈ Finset.range N, ‖a i‖ ^ (-σ) := by
          rw [Finset.mul_sum]
          refine Finset.sum_congr rfl fun i _ => ?_
          rw [norm_div_rpow]; ring
        rw [hrw]
        have hc : 0 ≤ K * ‖z‖ ^ σ := mul_nonneg hK (Real.rpow_nonneg (norm_nonneg _) _)
        calc K * ‖z‖ ^ σ * ∑ i ∈ Finset.range N, ‖a i‖ ^ (-σ)
            ≤ K * ‖z‖ ^ σ * ∑' n, ‖a n‖ ^ (-σ) := mul_le_mul_of_nonneg_left hpart hc
          _ = K * (∑' n, ‖a n‖ ^ (-σ)) * ‖z‖ ^ σ := by ring

end QOU.Mathlib.CanonicalProductGrowth
