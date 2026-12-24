import QOU.Transcendental.QCalculus.CanonicalProductGrowth.PowSuccLeRpowOfLeOne

/-!
# `CanonicalProductGrowth`, step 5 of 14: `norm_weierstrassFactor_le_exp_rpow`

Split from `QOU.Transcendental.QCalculus.CanonicalProductGrowth` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 norm_weierstrassFactor_le_exp_rpow
-/

namespace QOU.Mathlib.CanonicalProductGrowth

open HadamardFactorization
open WeierstrassFactorEstimate (expSumR re_expSum_le)

/-- **Unified factor bound.** For `0 < σ` and `p ≤ σ ≤ p + 1`, every `w` satisfies
    `‖Eₚ(w)‖ ≤ exp (K · ‖w‖^σ)` with `K = growthConst p σ`. -/
theorem norm_weierstrassFactor_le_exp_rpow (p : ℕ) {σ : ℝ} (hσ0 : 0 < σ)
    (hpσ : (p : ℝ) ≤ σ) (hσp : σ ≤ (p : ℝ) + 1) (w : ℂ) :
    ‖weierstrassFactor p w‖ ≤ Real.exp (growthConst p σ * ‖w‖ ^ σ) := by
  set x := ‖w‖ with hxdef
  have hx0 : 0 ≤ x := norm_nonneg w
  have hK := one_le_growthConst p hσ0
  have hxσ : 0 ≤ x ^ σ := Real.rpow_nonneg hx0 σ
  rcases le_total x 1 with hx1 | hx1
  · -- small argument
    calc ‖weierstrassFactor p w‖ ≤ Real.exp (x ^ (p + 1)) :=
          norm_weierstrassFactor_le_exp_of_norm_le_one p hx1
      _ ≤ Real.exp (growthConst p σ * x ^ σ) := by
          apply Real.exp_le_exp.mpr
          have := pow_succ_le_rpow_of_le_one p hx0 hx1 hσ0.le hσp
          nlinarith
  · -- large argument
    have hlog : Real.log (1 + x) ≤ (1 + x) ^ σ / σ :=
      Real.log_le_rpow_div (by linarith) hσ0
    have h2x : (1 + x) ^ σ ≤ (2 : ℝ) ^ σ * x ^ σ := by
      rw [← Real.mul_rpow (by norm_num) hx0]
      exact Real.rpow_le_rpow (by linarith) (by linarith) hσ0.le
    have hS : expSumR p x ≤ p * x ^ σ := by
      have h := expSumR_le_of_one_le p hx1
      have hp : x ^ p ≤ x ^ σ := by
        rw [← Real.rpow_natCast]
        exact Real.rpow_le_rpow_of_exponent_le hx1 hpσ
      have : (p : ℝ) * x ^ p ≤ p * x ^ σ :=
        mul_le_mul_of_nonneg_left hp (Nat.cast_nonneg p)
      linarith
    have h1x : 1 + x = Real.exp (Real.log (1 + x)) :=
      (Real.exp_log (by linarith)).symm
    calc ‖weierstrassFactor p w‖ ≤ (1 + x) * Real.exp (expSumR p x) :=
          norm_weierstrassFactor_le p w
      _ = Real.exp (Real.log (1 + x) + expSumR p x) := by
          rw [Real.exp_add, ← h1x]
      _ ≤ Real.exp (growthConst p σ * x ^ σ) := by
          apply Real.exp_le_exp.mpr
          have hdiv : (1 + x) ^ σ / σ ≤ (2 : ℝ) ^ σ * x ^ σ / σ :=
            div_le_div_of_nonneg_right h2x hσ0.le
          have hrw : (2 : ℝ) ^ σ * x ^ σ / σ = (2 : ℝ) ^ σ / σ * x ^ σ := by ring
          unfold growthConst
          nlinarith

end QOU.Mathlib.CanonicalProductGrowth
