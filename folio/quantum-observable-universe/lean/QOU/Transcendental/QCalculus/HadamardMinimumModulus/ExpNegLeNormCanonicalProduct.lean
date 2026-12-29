import QOU.Transcendental.QCalculus.HadamardMinimumModulus.ExpNegLeNormWeierstrassFactorDiv
import QOU.Transcendental.QCalculus.HadamardQuotient.MultipliableCanonicalProduct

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
theorem exp_neg_le_norm_canonicalProduct {ι : Type*} {a : ι → ℂ} (p : ℕ) {σ : ℝ}
    (ha : ∀ i, a i ≠ 0) (hσ0 : 0 < σ) (hpσ : (p : ℝ) ≤ σ) (hσp : σ ≤ (p : ℝ) + 1)
    (hs : Summable (fun i => ‖a i‖ ^ (-σ))) {z : ℂ} (hz : 1 / 2 ≤ ‖z‖)
    (hsep : ∀ i, ‖a i‖ ^ (-σ) ≤ ‖z - a i‖) :
    Real.exp (-(minModConst p σ ‖z‖ * (∑' i, ‖a i‖ ^ (-σ)) * ‖z‖ ^ σ))
      ≤ ‖∏' i, weierstrassFactor p (z / a i)‖ := by
  set K := minModConst p σ ‖z‖
  have hK : 0 ≤ K := le_trans (by norm_num) (two_le_minModConst p hσ0.le hz)
  have hmult := QOU.Mathlib.HadamardQuotient.multipliable_canonicalProduct p ha hσ0 hσp hs z
  have htend := (hmult.hasProd).norm
  refine ge_of_tendsto' htend fun s => ?_
  have hnn : ∀ i, 0 ≤ ‖a i‖ ^ (-σ) := fun i => Real.rpow_nonneg (norm_nonneg _) _
  have hpart : ∑ i ∈ s, ‖a i‖ ^ (-σ) ≤ ∑' i, ‖a i‖ ^ (-σ) :=
    hs.sum_le_tsum _ (fun i _ => hnn i)
  have hrw : ∑ i ∈ s, K * ‖z / a i‖ ^ σ = K * ‖z‖ ^ σ * ∑ i ∈ s, ‖a i‖ ^ (-σ) := by
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [QOU.Mathlib.CanonicalProductGrowth.norm_div_rpow]; ring
  have hc : 0 ≤ K * ‖z‖ ^ σ := mul_nonneg hK (Real.rpow_nonneg (norm_nonneg _) _)
  calc Real.exp (-(K * (∑' i, ‖a i‖ ^ (-σ)) * ‖z‖ ^ σ))
      ≤ Real.exp (∑ i ∈ s, -(K * ‖z / a i‖ ^ σ)) := by
        apply Real.exp_le_exp.mpr
        rw [Finset.sum_neg_distrib, hrw]
        have := mul_le_mul_of_nonneg_left hpart hc
        linarith
    _ = ∏ i ∈ s, Real.exp (-(K * ‖z / a i‖ ^ σ)) := Real.exp_sum _ _
    _ ≤ ∏ i ∈ s, ‖weierstrassFactor p (z / a i)‖ :=
        Finset.prod_le_prod₀ (fun i _ => (Real.exp_pos _).le)
          (fun i _ => exp_neg_le_norm_weierstrassFactor_div p hσ0 hpσ hσp (ha i) hz (hsep i))

end QOU.Mathlib.HadamardMinimumModulus
