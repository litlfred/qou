/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningAiry.AiryResidual2

set_option autoImplicit false

/-!
# Comparison in the Airy window: `Airy.first`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate

noncomputable section

variable {C c e K M R δ w t : ℝ} {a : ℝ → ℝ}

variable {S S' : ℝ → ℂ} {ω : ℂ}

theorem Airy.first (A : Airy S S' ω) (M0 : 0 ≤ M) (R1 : 1 ≤ R) (bd : ∀ x, |x| ≤ R → ‖S x‖ ≤ M ∧ ‖S' x‖ ≤ M)
    {x : ℝ} (δ0 : 0 < δ) (hx : |x| + δ ≤ R) : ‖S (x + δ) - S x - δ * S' x‖ ≤ 2 * (M * R) * δ ^ 2 := by
  have sub : ∀ y ∈ uIcc x (x + δ), |y| ≤ R := fun y hy => by
    have d := dist_le_of_mem hy
    rw [abs_of_pos δ0] at d
    have := abs_add_le (y - x) x
    rw [sub_add_cancel] at this
    linarith
  have B : ∀ y, |y| ≤ R → ∀ z : ℝ, |z| ≤ M → |-y * z| ≤ M * R := fun y hy z hz => by
    rw [abs_mul, abs_neg, mul_comm]; exact mul_le_mul hz hy (abs_nonneg _) M0
  have r := taylor_one (s := x) (t := δ) (E := M * R) (by positivity) (fun y _ => A.re0 y) (fun y _ => A.re1 y) (fun y hy => B y (sub y hy) _ ((abs_re_le_norm _).trans (bd y (sub y hy)).1))
  have i := taylor_one (s := x) (t := δ) (E := M * R) (by positivity) (fun y _ => A.im0 y) (fun y _ => A.im1 y) (fun y hy => B y (sub y hy) _ ((abs_im_le_norm _).trans (bd y (sub y hy)).1))
  refine (norm_le_abs_re_add_abs_im _).trans ?_
  rw [sub_re, sub_im, sub_re, sub_im, re_ofReal_mul, im_ofReal_mul]
  linarith

end

end QOU.TaylorWoodward.TurningPoint
