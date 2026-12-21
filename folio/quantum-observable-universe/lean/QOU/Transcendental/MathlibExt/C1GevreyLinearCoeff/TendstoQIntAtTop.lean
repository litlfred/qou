import QOU.Transcendental.MathlibExt.C1GevreyLinearCoeff

/-!
# `C1GevreyLinearCoeff`, step 2 of 11: `tendsto_qInt_atTop`

Split from `QOU.Transcendental.MathlibExt.C1GevreyLinearCoeff` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 tendsto_qInt_atTop
-/

namespace C1GevreyLinearCoeff

open Filter Topology Real

open QOU.Core.C1GevreyLinearCoeffAlgebra

variable {q : ℝ}

theorem tendsto_qInt_atTop (hq : 1 < q) : Tendsto (qIntBal q) atTop atTop := by
  have hq0 : 0 < q := by linarith
  have hqi : q * q⁻¹ = 1 := mul_inv_cancel₀ hq0.ne'
  have hh := sub_inv_pos hq hqi
  have hlow : ∀ n : ℕ, (q ^ n - 1) / (q - q⁻¹) ≤ qIntBal q n := by
    intro n
    simp only [qIntBal, qIntBalRing, ← div_eq_mul_inv]
    have : q⁻¹ ^ n ≤ 1 := pow_le_one₀ (inv_nonneg.mpr hq0.le)
      (inv_lt_one_of_one_lt₀ hq).le
    gcongr
  refine tendsto_atTop_mono hlow ?_
  have h1 : Tendsto (fun n : ℕ => q ^ n - 1) atTop atTop :=
    tendsto_atTop_add_const_right _ (-1)
      (by simpa using tendsto_pow_atTop_atTop_of_one_lt hq)
  exact h1.atTop_div_const hh

end C1GevreyLinearCoeff
