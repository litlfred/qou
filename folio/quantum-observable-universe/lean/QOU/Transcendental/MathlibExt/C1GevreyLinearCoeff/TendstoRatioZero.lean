import QOU.Transcendental.MathlibExt.C1GevreyLinearCoeff.DivTendstoZeroOfTwoStepDiff
import QOU.Transcendental.MathlibExt.C1GevreyLinearCoeff

/-!
# `C1GevreyLinearCoeff`, step 6 of 11: `tendsto_ratio_zero`

Split from `QOU.Transcendental.MathlibExt.C1GevreyLinearCoeff` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 tendsto_ratio_zero
-/

namespace C1GevreyLinearCoeff

open Filter Topology Real

open QOU.Core.C1GevreyLinearCoeffAlgebra

variable {q : ℝ} {k : ℕ} {b : ℕ → ℝ}

/-- **The consecutive ratio of a positive C1 solution tends to `0`.** -/
theorem tendsto_ratio_zero (hq : 1 < q) (hk : 1 ≤ k) (hb : ∀ m, 0 < b m)
    (hrec : IsC1Solution q k b) :
    Tendsto (fun m => b (m + 1) / b m) atTop (𝓝 0) := by
  have hq0 : 0 < q := by linarith
  have hqi : q * q⁻¹ = 1 := mul_inv_cancel₀ hq0.ne'
  have hd : (q - q⁻¹) * (q - q⁻¹)⁻¹ = 1 := mul_inv_cancel₀ (sub_inv_pos hq hqi).ne'
  have hε : Tendsto (fun m : ℕ => 1 / qIntBal q (m + k + 1)) atTop (𝓝 0) := by
    have := (tendsto_qInt_atTop hq).comp (tendsto_add_atTop_nat (k + 1))
    (have hsf := this.inv_tendsto_atTop; simp [Function.comp, add_assoc] at hsf ⊢; exact hsf)
  refine tendsto_zero_of_two_step_contraction (ρ := q⁻¹)
    (fun m => (div_pos (hb _) (hb _)).le) hε (inv_nonneg.mpr hq0.le)
    (inv_lt_one_of_one_lt₀ hq) ?_
  intro m
  have hQ1 : 0 < qIntBal q (m + k + 1) := qInt_pos hq hqi hd (by omega)
  have hstep := ratio_two_step_le hq hqi hd hk hb hrec m
    (mul_inv_cancel₀ (hb m).ne') (mul_inv_cancel₀ (hb (m + 2)).ne')
    (mul_inv_cancel₀ hQ1.ne')
  simpa [show m + 2 + 1 = m + 3 by omega, div_eq_mul_inv] using hstep

end C1GevreyLinearCoeff
