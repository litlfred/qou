import QOU.Transcendental.QCalculus.HadamardMinimumModulus.ExpNegLeNormWeierstrassFactorDiv

/-!
# `HadamardMinimumModulus`, step 7 of 15: `exp_neg_le_norm_canonicalProduct`

Split from `QOU.Transcendental.QCalculus.HadamardMinimumModulus` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 exp_neg_le_norm_canonicalProduct
-/

namespace QOU.Mathlib.HadamardMinimumModulus

open HadamardFactorization
open QOU.Mathlib.CanonicalProductGrowth
open WeierstrassFactorEstimate (expSum)

/-- **Minimum modulus of the canonical product at a separated point.** Let all `aₙ ≠ 0`,
`0 < σ`, `p ≤ σ ≤ p + 1`, `∑ ‖aₙ‖^{-σ} = S < ∞`. If `‖z‖ ≥ 1/2` and `z` is separated from
every zero, `‖z - aₙ‖ ≥ ‖aₙ‖^{-σ}`, then
`exp (-K · S · ‖z‖^σ) ≤ ‖∏' n, Eₚ(z/aₙ)‖`, `K = minModConst p σ ‖z‖`. -/
theorem exp_neg_le_norm_canonicalProduct {a : ℕ → ℂ} (p : ℕ) {σ : ℝ}
    (ha : ∀ n, a n ≠ 0) (hσ0 : 0 < σ) (hpσ : (p : ℝ) ≤ σ) (hσp : σ ≤ (p : ℝ) + 1)
    (hs : Summable (fun n => ‖a n‖ ^ (-σ))) {z : ℂ} (hz : 1 / 2 ≤ ‖z‖)
    (hsep : ∀ n, ‖a n‖ ^ (-σ) ≤ ‖z - a n‖) :
    Real.exp (-(minModConst p σ ‖z‖ * (∑' n, ‖a n‖ ^ (-σ)) * ‖z‖ ^ σ))
      ≤ ‖∏' n, weierstrassFactor p (z / a n)‖ := by
  set K := minModConst p σ ‖z‖
  have hK : 0 ≤ K := le_trans (by norm_num) (two_le_minModConst p hσ0.le hz)
  have hmult := multipliable_canonicalProduct_rpow p ha hσ0 hσp hs z
  have htend := (hmult.hasProd.tendsto_prod_nat).norm
  refine ge_of_tendsto' htend fun N => ?_
  have hnn : ∀ n, 0 ≤ ‖a n‖ ^ (-σ) := fun n => Real.rpow_nonneg (norm_nonneg _) _
  have hpart : ∑ i ∈ Finset.range N, ‖a i‖ ^ (-σ) ≤ ∑' n, ‖a n‖ ^ (-σ) :=
    hs.sum_le_tsum _ (fun n _ => hnn n)
  have hrw : ∑ i ∈ Finset.range N, K * ‖z / a i‖ ^ σ
      = K * ‖z‖ ^ σ * ∑ i ∈ Finset.range N, ‖a i‖ ^ (-σ) := by
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [norm_div_rpow]; ring
  have hc : 0 ≤ K * ‖z‖ ^ σ := mul_nonneg hK (Real.rpow_nonneg (norm_nonneg _) _)
  calc Real.exp (-(K * (∑' n, ‖a n‖ ^ (-σ)) * ‖z‖ ^ σ))
      ≤ Real.exp (∑ i ∈ Finset.range N, -(K * ‖z / a i‖ ^ σ)) := by
        apply Real.exp_le_exp.mpr
        rw [Finset.sum_neg_distrib, hrw]
        have := mul_le_mul_of_nonneg_left hpart hc
        linarith
    _ = ∏ i ∈ Finset.range N, Real.exp (-(K * ‖z / a i‖ ^ σ)) := Real.exp_sum _ _
    _ ≤ ∏ i ∈ Finset.range N, ‖weierstrassFactor p (z / a i)‖ :=
        Finset.prod_le_prod₀ (fun i _ => (Real.exp_pos _).le)
          (fun i _ => exp_neg_le_norm_weierstrassFactor_div p hσ0 hpσ hσp (ha i) hz (hsep i))
    _ = ‖∏ i ∈ Finset.range N, weierstrassFactor p (z / a i)‖ := (norm_prod _ _).symm

end QOU.Mathlib.HadamardMinimumModulus
