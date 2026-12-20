import QOU.Transcendental.QCalculus.HadamardMinimumModulus.NormExpSumLe

/-!
# `HadamardMinimumModulus`, step 3 of 15: `norm_one_sub_mul_exp_le_norm_weierstrassFactor`

Split from `QOU.Transcendental.QCalculus.HadamardMinimumModulus` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 norm_one_sub_mul_exp_le_norm_weierstrassFactor
-/

namespace QOU.Mathlib.HadamardMinimumModulus

open HadamardFactorization
open QOU.Mathlib.CanonicalProductGrowth
open WeierstrassFactorEstimate (expSum)

/-- For `‖w‖ ≥ 1/2`, `‖1 - w‖ · exp (-p·2^p·‖w‖^p) ≤ ‖Eₚ(w)‖`; equivalently
`log ‖Eₚ(w)‖ ≥ log ‖1 - w‖ - p·2^p·‖w‖^p`. -/
theorem norm_one_sub_mul_exp_le_norm_weierstrassFactor (p : ℕ) {w : ℂ} (hw : 1 / 2 ≤ ‖w‖) :
    ‖1 - w‖ * Real.exp (-(p * 2 ^ p * ‖w‖ ^ p)) ≤ ‖weierstrassFactor p w‖ := by
  have hdef : weierstrassFactor p w = (1 - w) * Complex.exp (expSum p w) := rfl
  rw [hdef, norm_mul, Complex.norm_exp]
  refine mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr ?_) (norm_nonneg _)
  have h1 := norm_expSum_le p hw
  have h2 : -‖expSum p w‖ ≤ (expSum p w).re :=
    (abs_le.mp (Complex.abs_re_le_norm (expSum p w))).1
  linarith

end QOU.Mathlib.HadamardMinimumModulus
