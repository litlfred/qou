/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningAiry.AiryBounded

set_option autoImplicit false

/-!
# Comparison in the Airy window: `Airy.residual`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate

noncomputable section

variable {C c e K M R δ w t : ℝ} {a : ℝ → ℝ}

variable {S S' : ℝ → ℂ} {ω : ℂ}

theorem Airy.residual (A : Airy S S' ω) (M0 : 0 ≤ M) (R1 : 1 ≤ R) (bd : ∀ x, |x| ≤ R → ‖S x‖ ≤ M ∧ ‖S' x‖ ≤ M)
    {x b : ℝ} (δ0 : 0 < δ) (δ1 : δ ≤ 1) (hx : |x| + δ ≤ R) (B0 : 0 ≤ C) (hb : |b - (1 - δ ^ 2 * x / 2)| ≤ C * (δ ^ 2 * x) ^ 2) :
    ‖S (x + δ) + S (x - δ) - 2 * b * S x‖ ≤ 2 * (4 * M * R + 2 * C * R ^ 2 * M) * δ ^ 3 := by
  have r := airy_residual A.re0 A.re1 M0 R1 (fun x hx => (abs_re_le_norm _).trans (bd x hx).1) (fun x hx => (abs_re_le_norm _).trans (bd x hx).2) δ0 δ1 hx B0 hb
  have i := airy_residual A.im0 A.im1 M0 R1 (fun x hx => (abs_im_le_norm _).trans (bd x hx).1) (fun x hx => (abs_im_le_norm _).trans (bd x hx).2) δ0 δ1 hx B0 hb
  refine (norm_le_abs_re_add_abs_im _).trans ?_
  rw [sub_re, sub_im, add_re, add_im, show (2 : ℂ) * b = ((2 * b : ℝ) : ℂ) by push_cast; ring, re_ofReal_mul, im_ofReal_mul]
  linarith

end

end QOU.TaylorWoodward.TurningPoint
