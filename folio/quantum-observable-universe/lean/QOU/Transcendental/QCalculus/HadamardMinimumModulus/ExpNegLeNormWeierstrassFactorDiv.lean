import QOU.Transcendental.QCalculus.HadamardMinimumModulus.PowLeTwoMulRpow

/-!
# `HadamardMinimumModulus`, step 6 of 15: `exp_neg_le_norm_weierstrassFactor_div`

Split from `QOU.Transcendental.QCalculus.HadamardMinimumModulus` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 exp_neg_le_norm_weierstrassFactor_div
-/

namespace QOU.Mathlib.HadamardMinimumModulus

open HadamardFactorization
open QOU.Mathlib.CanonicalProductGrowth
open WeierstrassFactorEstimate (expSum)

/-- **Per-factor minimum modulus.** If `b ≠ 0`, `‖z‖ ≥ 1/2`, `p ≤ σ ≤ p + 1`, `0 < σ`,
and `z` is separated from `b` by `‖z - b‖ ≥ ‖b‖^{-σ}`, then
`exp (-K · ‖z/b‖^σ) ≤ ‖Eₚ(z/b)‖` with `K = minModConst p σ ‖z‖`. -/
theorem exp_neg_le_norm_weierstrassFactor_div (p : ℕ) {σ : ℝ} (hσ0 : 0 < σ)
    (hpσ : (p : ℝ) ≤ σ) (hσp : σ ≤ (p : ℝ) + 1) {z b : ℂ} (hb : b ≠ 0)
    (hz : 1 / 2 ≤ ‖z‖) (hsep : ‖b‖ ^ (-σ) ≤ ‖z - b‖) :
    Real.exp (-(minModConst p σ ‖z‖ * ‖z / b‖ ^ σ)) ≤ ‖weierstrassFactor p (z / b)‖ := by
  set r := ‖z‖ with hr
  set t := ‖z / b‖ with ht
  set K := minModConst p σ r with hK
  have hbpos : 0 < ‖b‖ := norm_pos_iff.mpr hb
  have ht0 : 0 ≤ t := norm_nonneg _
  have hX : 0 ≤ t ^ σ := Real.rpow_nonneg ht0 σ
  have hK2 : 2 ≤ K := two_le_minModConst p hσ0.le hz
  have hlog : 0 ≤ Real.log (2 * r) := Real.log_nonneg (by linarith)
  rcases le_or_gt t (1 / 2) with hsmall | hlarge
  · -- small `t`: the Weierstrass estimate
    have h1 := exp_neg_le_norm_weierstrassFactor_of_small p hsmall
    have h2 : t ^ (p + 1) ≤ t ^ σ :=
      pow_succ_le_rpow_of_le_one p ht0 (by linarith) hσ0.le hσp
    refine le_trans (Real.exp_le_exp.mpr ?_) h1
    nlinarith
  · -- large `t`: the separation controls the linear factor
    have h1 := norm_one_sub_mul_exp_le_norm_weierstrassFactor p hlarge.le
    -- `‖1 - z/b‖ ≥ exp (-(σ+1) log (2r))`
    have hb2r : ‖b‖ ≤ 2 * r := by
      have : t = r / ‖b‖ := by rw [ht, hr, norm_div]
      rw [this, lt_div_iff₀ hbpos] at hlarge
      linarith
    have hlin : Real.exp (-((σ + 1) * Real.log (2 * r))) ≤ ‖1 - z / b‖ := by
      have heq : 1 - z / b = (b - z) / b := by field_simp
      rw [heq, norm_div, norm_sub_rev]
      have hrp : ‖b‖ ^ (-σ) / ‖b‖ = Real.exp (-((σ + 1) * Real.log ‖b‖)) := by
        rw [Real.rpow_def_of_pos hbpos]
        conv_lhs => rw [show ‖b‖ = Real.exp (Real.log ‖b‖) from (Real.exp_log hbpos).symm]
        rw [Real.log_exp, ← Real.exp_sub]
        congr 1; ring
      have hlogb : Real.log ‖b‖ ≤ Real.log (2 * r) := Real.log_le_log hbpos hb2r
      calc Real.exp (-((σ + 1) * Real.log (2 * r)))
          ≤ Real.exp (-((σ + 1) * Real.log ‖b‖)) := by
            apply Real.exp_le_exp.mpr
            have : 0 ≤ σ + 1 := by linarith
            nlinarith
        _ = ‖b‖ ^ (-σ) / ‖b‖ := hrp.symm
        _ ≤ ‖z - b‖ / ‖b‖ := div_le_div_of_nonneg_right hsep hbpos.le
    have hcomb : Real.exp (-((σ + 1) * Real.log (2 * r) + p * 2 ^ p * t ^ p))
        ≤ ‖weierstrassFactor p (z / b)‖ := by
      calc Real.exp (-((σ + 1) * Real.log (2 * r) + p * 2 ^ p * t ^ p))
          = Real.exp (-((σ + 1) * Real.log (2 * r))) * Real.exp (-(p * 2 ^ p * t ^ p)) := by
            rw [← Real.exp_add]; ring_nf
        _ ≤ ‖1 - z / b‖ * Real.exp (-(p * 2 ^ p * t ^ p)) :=
            mul_le_mul_of_nonneg_right hlin (Real.exp_pos _).le
        _ ≤ ‖weierstrassFactor p (z / b)‖ := h1
    refine le_trans (Real.exp_le_exp.mpr ?_) hcomb
    -- `(σ+1) log(2r) + p 2^p t^p ≤ K t^σ`
    have hA : t ^ p ≤ 2 * t ^ σ := pow_le_two_mul_rpow hlarge.le hpσ hσp
    have hB : 1 ≤ 2 ^ σ * t ^ σ := by
      rw [← Real.mul_rpow (by norm_num) ht0]
      exact Real.one_le_rpow (by linarith) hσ0.le
    have hc1 : 0 ≤ (σ + 1) * Real.log (2 * r) := by
      have : 0 ≤ σ + 1 := by linarith
      positivity
    have h1' : (σ + 1) * Real.log (2 * r) ≤ (σ + 1) * Real.log (2 * r) * (2 ^ σ * t ^ σ) := by
      have := mul_le_mul_of_nonneg_left hB hc1
      linarith
    have hc2 : (0 : ℝ) ≤ p * 2 ^ p := by positivity
    have h2' : p * 2 ^ p * t ^ p ≤ p * 2 ^ p * (2 * t ^ σ) := mul_le_mul_of_nonneg_left hA hc2
    have hKX : K * t ^ σ = 2 * t ^ σ + p * 2 ^ p * (2 * t ^ σ)
        + (σ + 1) * Real.log (2 * r) * (2 ^ σ * t ^ σ) := by
      rw [hK]; unfold minModConst; rw [pow_succ]; ring
    nlinarith

end QOU.Mathlib.HadamardMinimumModulus
