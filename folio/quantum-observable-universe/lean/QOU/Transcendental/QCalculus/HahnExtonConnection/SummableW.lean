/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.QCalculus.HahnExtonConnection.SummableGauss

/-!
# `HahnExtonConnection`, step 6 of 21: `summable_W`

One step of the proof of Morita's connection formula for the Hahn–Exton `q`-Bessel function. The
overview is in `QOU.Transcendental.QCalculus.HahnExtonConnection`.

Archimedean step: T2 `summable_W`
-/

set_option autoImplicit false

namespace QOU.HahnExtonConnection

open Finset Filter Topology QOU.Core.QPochhammerThetaTerm QOU.Core.QPochhammerPartialFractions
open QOU.Core.HahnExtonExponents MathlibExt.QPochhammerTheta

variable {p c : ℂ}

theorem summable_W (hp : p ≠ 0) (hp1 : ‖p‖ < 1) (hc : c ≠ 0) (hcp : Generic p p⁻¹ c c⁻¹) {y : ℂ}
    (hy : y ≠ 0) : Summable fun k => ‖W p c k * y ^ k‖ := by
  have hW : ∃ C : ℝ, 0 ≤ C ∧ ∀ k, ‖W p c k‖ ≤ C * (‖c‖ ^ k * ‖p‖ ^ (k * (k + 1))) := by
    obtain ⟨C₁, h₁, H₁⟩ := exists_inv_bound hp1 (hcp.left_succ)
    obtain ⟨C₂, h₂, H₂⟩ := exists_inv_bound hp1 (hcp.pow)
    refine ⟨C₁ * C₂, mul_nonneg h₁ h₂, fun k => ?_⟩
    rw [W, Ring.inverse_eq_inv, mul_inv, norm_mul, norm_mul, norm_mul, norm_pow, norm_pow, mul_comm]
    exact mul_le_mul_of_nonneg_right (mul_le_mul (H₁ k) (H₂ k) (norm_nonneg _) h₁) (by positivity)
  obtain ⟨C, -, hC⟩ := hW
  refine Summable.of_nonneg_of_le (fun _ => norm_nonneg _) (fun k => ?_)
    ((summable_gauss hp hp1 (mul_ne_zero hc hy)).mul_left C)
  rw [norm_mul, norm_pow, norm_mul, mul_pow]
  calc _ ≤ C * (‖c‖ ^ k * ‖p‖ ^ (k * (k + 1))) * ‖y‖ ^ k :=
        mul_le_mul_of_nonneg_right (hC k) (by positivity)
    _ = _ := by ring

end QOU.HahnExtonConnection
