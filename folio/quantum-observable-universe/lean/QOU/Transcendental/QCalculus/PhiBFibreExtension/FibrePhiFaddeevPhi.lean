/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.AxisDefs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExpMulEqOneOfMulEqInt
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExtensionAdd
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExtensionAddInv
import QOU.Transcendental.QCalculus.FaddeevQuantumDilogarithm.PhiBZero

/-!
# Faddeev's quantum dilogarithm for real `b`

Archimedean step: T3 `fibrePhi_faddeevPhi`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric
open QOU.MathlibExt.FaddeevQuantumDilogarithm (FaddeevPhi)

namespace Complex.Faddeev

/-- **Both modular-double shift equations hold for every `b` with `Re b > 0`**, real `b` included. -/
theorem fibrePhi_faddeevPhi {b : ℂ} (hb : 0 < b.re) : FaddeevPhi b (fibrePhi b) := by
  have hb0 : b ≠ 0 := by rintro rfl; simp at hb
  have out : ∀ v ∈ zeroLattice b, (zeroLattice b)ᶜ.indicator (fun w => (extension b w)⁻¹) v = 0 :=
    fun v hv => indicator_of_notMem (notMem_compl_iff.2 hv) _
  refine ⟨hb, fun z => ?_, fun z hz => ?_⟩
  · have e2 : axisPoint b (z - I * (b / 2)) = axisPoint b (z + I * (b / 2)) - b := by
      unfold axisPoint; linear_combination (b) * I_sq
    have hp : 1 + exp (2 * Real.pi * b * z) = 1 - expMul b (axisPoint b (z - I * (b / 2))) := by
      have : axisPoint b (z - I * (b / 2)) * (2 * Real.pi * I * b) = Real.pi * I + 2 * Real.pi * b * z := by
        unfold axisPoint; field_simp
        linear_combination (I * b ^ 2 - 2 * b * z) * I_sq
      unfold expMul; rw [this, exp_add, exp_pi_mul_I]; ring
    rw [hp]
    have e3 : axisPoint b (z + I * (b / 2)) = axisPoint b (z - I * (b / 2)) + b := by rw [e2]; ring
    unfold fibrePhi; rw [e3]
    generalize axisPoint b (z - I * (b / 2)) = u
    by_cases h : 1 - expMul b u = 0
    · rw [h, zero_mul]
      refine out _ ?_
      obtain ⟨k, hk⟩ := exp_eq_one_iff.1 (sub_eq_zero.1 h).symm
      refine ⟨k, 0, ?_⟩
      apply mul_right_cancel₀ two_pi_I_ne_zero; push_cast; linear_combination hk
    · have hiff : u ∈ zeroLattice b ↔ u + b ∈ zeroLattice b := by
        constructor
        · rintro ⟨k, j, hk⟩
          rcases j with _ | j
          · exact absurd (by rw [expMul_eq_one_of_mul_eq_int (k := k) (by rw [hk]; simp), sub_self]) h
          · exact ⟨k, j, by push_cast at hk; linear_combination hk⟩
        · rintro ⟨k, j, hk⟩; exact ⟨k, j + 1, by push_cast; linear_combination hk⟩
      by_cases hu : u ∈ zeroLattice b
      · rw [out _ hu, out _ (hiff.1 hu), mul_zero]
      · rw [indicator_of_mem (show u ∈ (zeroLattice b)ᶜ from hu), indicator_of_mem (show u + b ∈ (zeroLattice b)ᶜ from fun hn => hu (hiff.2 hn)),
          extension_add hb h, mul_inv, mul_inv_cancel_left₀ h]
  · have e3 : axisPoint b (z + I / (2 * b)) = axisPoint b (z - I / (2 * b)) + b⁻¹ := by
      unfold axisPoint; field_simp; linear_combination (-2) * I_sq
    have hp : 1 + exp (2 * Real.pi * z / b) = 1 - expMul b⁻¹ (axisPoint b (z - I / (2 * b))) := by
      have : axisPoint b (z - I / (2 * b)) * (2 * Real.pi * I * b⁻¹) = Real.pi * I + 2 * Real.pi * z / b := by
        unfold axisPoint; field_simp
        linear_combination (I - 2 * b * z) * I_sq
      unfold expMul; rw [this, exp_add, exp_pi_mul_I]; ring
    rw [hp] at hz ⊢
    unfold fibrePhi; rw [e3]
    generalize axisPoint b (z - I / (2 * b)) = u at hz ⊢
    have hiff : u ∈ zeroLattice b ↔ u + b⁻¹ ∈ zeroLattice b := by
      constructor
      · rintro ⟨k, j, hk⟩; exact ⟨k + 1, j, by rw [add_mul, inv_mul_cancel₀ hb0]; push_cast; linear_combination hk⟩
      · rintro ⟨k, j, hk⟩; rw [add_mul, inv_mul_cancel₀ hb0] at hk; exact ⟨k - 1, j, by push_cast; linear_combination hk⟩
    by_cases hu : u ∈ zeroLattice b
    · rw [out _ hu, out _ (hiff.1 hu), mul_zero]
    · rw [indicator_of_mem (show u ∈ (zeroLattice b)ᶜ from hu), indicator_of_mem (show u + b⁻¹ ∈ (zeroLattice b)ᶜ from fun hn => hu (hiff.2 hn)),
        extension_add_inv hb hz, mul_inv, mul_inv_cancel_left₀ hz]

end Complex.Faddeev
