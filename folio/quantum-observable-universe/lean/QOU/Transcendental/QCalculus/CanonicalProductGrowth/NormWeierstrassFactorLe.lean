import QOU.Transcendental.QCalculus.CanonicalProductGrowth

/-!
# `CanonicalProductGrowth`, step 2 of 14: `norm_weierstrassFactor_le`

Split from `QOU.Transcendental.QCalculus.CanonicalProductGrowth` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 norm_weierstrassFactor_le
-/

namespace QOU.Mathlib.CanonicalProductGrowth

open HadamardFactorization
open WeierstrassFactorEstimate (expSumR re_expSum_le)

/-- For every `w`, `‖Eₚ(w)‖ ≤ (1 + ‖w‖) · exp (Sₚ(‖w‖))`. -/
theorem norm_weierstrassFactor_le (p : ℕ) (w : ℂ) :
    ‖weierstrassFactor p w‖ ≤ (1 + ‖w‖) * Real.exp (expSumR p ‖w‖) := by
  have hdef : weierstrassFactor p w
      = (1 - w) * Complex.exp (WeierstrassFactorEstimate.expSum p w) := rfl
  rw [hdef, norm_mul, Complex.norm_exp]
  have h1 : ‖1 - w‖ ≤ 1 + ‖w‖ := by
    calc ‖1 - w‖ ≤ ‖(1 : ℂ)‖ + ‖w‖ := norm_sub_le _ _
      _ = 1 + ‖w‖ := by simp
  have h2 : Real.exp (WeierstrassFactorEstimate.expSum p w).re
      ≤ Real.exp (expSumR p ‖w‖) := Real.exp_le_exp.mpr (re_expSum_le p w)
  exact mul_le_mul h1 h2 (Real.exp_pos _).le (by positivity)

end QOU.Mathlib.CanonicalProductGrowth
