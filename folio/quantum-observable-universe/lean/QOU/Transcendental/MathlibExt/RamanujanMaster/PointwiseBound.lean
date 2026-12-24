/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.RamanujanMaster.Defs
import QOU.Transcendental.MathlibExt.GammaVerticalDecay

/-!
# Pointwise bound for the integrand

The decay `e^{-θ|t|}` of `Γ` beats the growth `e^{A|t|}` of `φ`, because `A < θ < π/2`.

Archimedean step: T3 `Admissible.norm_R_le`
-/

set_option autoImplicit false

namespace Complex.RamanujanMaster

open MeasureTheory Set Filter Topology

variable {φ : ℂ → ℂ} {A P C δ : ℝ}

/-- The pointwise bound with the denominator kept. -/
theorem Admissible.norm_R_le (H : Admissible φ A P C δ) {x : ℝ} (hx : 0 < x) (n : ℕ) {s : ℂ}
    (h0 : 0 < s.re + n) (h1 : s.re < δ) :
    ‖R φ x n n s‖ ≤ (cG A (s.re + n) * (C * Real.exp (-(P * s.re))) * x ^ (-s.re))
      / (∏ j ∈ Finset.range n, ‖s + j‖) * Real.exp (-((angle A - A) * |s.im|)) := by
  have hG := norm_Gamma_le_exp_neg_mul_abs_im (a := s + n) (by simpa using h0) H.basic.2.1
    H.basic.2.2.1
  have hφ := H.bound (-s) (by simpa using h1)
  simp only [add_re, natCast_re, add_im, natCast_im, add_zero, neg_re, neg_im, abs_neg] at hG hφ
  unfold R
  rw [norm_mul, norm_div, norm_mul, norm_prod, norm_cpow_eq_rpow_re_of_pos hx, neg_re]
  have hp : 0 ≤ ∏ j ∈ Finset.range n, ‖s + (j : ℂ)‖ := Finset.prod_nonneg fun _ _ => norm_nonneg _
  calc _ ≤ (Real.cos (angle A) ^ (-(s.re + n)) * Real.Gamma (s.re + n)
          * Real.exp (-(angle A * |s.im|))) / (∏ j ∈ Finset.range n, ‖s + (j : ℂ)‖)
          * ((C * Real.exp (P * -s.re + A * |s.im|)) * x ^ (-s.re)) := by
        have h3 := (norm_nonneg _).trans hG
        gcongr
    _ = _ := by
        have : Real.exp (-(angle A * |s.im|)) * Real.exp (P * -s.re + A * |s.im|)
            = Real.exp (-(P * s.re)) * Real.exp (-((angle A - A) * |s.im|)) := by
          rw [← Real.exp_add, ← Real.exp_add]; congr 1; ring
        unfold cG
        linear_combination (Real.cos (angle A) ^ (-(s.re + n)) * Real.Gamma (s.re + n)
          / (∏ j ∈ Finset.range n, ‖s + (j : ℂ)‖) * C * x ^ (-s.re)) * this

end Complex.RamanujanMaster
