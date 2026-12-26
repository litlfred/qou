/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningTaylor.TaylorOne

set_option autoImplicit false

/-!
# Taylor bounds with a small step: `taylor_two`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set

noncomputable section

/-- Taylor's formula of second order -/
theorem taylor_two {f f' f'' f3 : ℝ → ℝ} {s t E : ℝ} (hE : 0 ≤ E) (hf : ∀ x ∈ uIcc s (s + t), HasDerivAt f (f' x) x)
    (hf' : ∀ x ∈ uIcc s (s + t), HasDerivAt f' (f'' x) x) (hf'' : ∀ x ∈ uIcc s (s + t), HasDerivAt f'' (f3 x) x)
    (b : ∀ x ∈ uIcc s (s + t), |f3 x| ≤ E) : |f (s + t) - f s - t * f' s - t ^ 2 / 2 * f'' s| ≤ E * |t| ^ 3 := by
  have sub : ∀ x ∈ uIcc s (s + t), uIcc s (s + (x - s)) ⊆ uIcc s (s + t) := fun x hx => by
    rw [add_sub_cancel]; exact uIcc_subset_uIcc left_mem_uIcc hx
  have h := sub_le_of_deriv (f := fun x => f x - (x - s) * f' s - (x - s) ^ 2 / 2 * f'' s) (f' := fun x => f' x - f' s - (x - s) * f'' s) (s := s) (t := t) (E := E * t ^ 2)
    (fun x hx => by
      have d := (hasDerivAt_id x).sub_const s
      refine (((hf x hx).sub (d.mul_const (f' s))).sub (((d.pow 2).div_const 2).mul_const (f'' s))).congr_deriv ?_
      simp) (fun x hx => by
      have := taylor_one (s := s) (t := x - s) hE (fun y hy => hf' y (sub x hx hy)) (fun y hy => hf'' y (sub x hx hy)) (fun y hy => b y (sub x hx hy))
      rw [add_sub_cancel] at this
      refine this.trans (mul_le_mul_of_nonneg_left ?_ hE)
      rw [← sq_abs, ← sq_abs t]; exact pow_le_pow_left₀ (abs_nonneg _) (dist_le_of_mem hx) 2)
  simp only [add_sub_cancel_left, sub_self, zero_mul, sub_zero] at h
  have e : f (s + t) - f s - t * f' s - t ^ 2 / 2 * f'' s = f (s + t) - t * f' s - t ^ 2 / 2 * f'' s - f s := by ring
  rw [e]
  refine (le_of_eq ?_).trans (h.trans (le_of_eq ?_))
  · norm_num
  · rw [← sq_abs t]; ring

/-- the data at the turning point: a coefficient with three bounded derivatives on a set -/
structure Coef (J : Set ℝ) (C : ℝ) (a a₁ a₂ a₃ : ℝ → ℝ) : Prop where
  d0 : ∀ x ∈ J, HasDerivAt a (a₁ x) x
  d1 : ∀ x ∈ J, HasDerivAt a₁ (a₂ x) x
  d2 : ∀ x ∈ J, HasDerivAt a₂ (a₃ x) x
  b0 : ∀ x ∈ J, |a x| ≤ 1
  b1 : ∀ x ∈ J, |a₁ x| ≤ C
  b2 : ∀ x ∈ J, |a₂ x| ≤ C
  b3 : ∀ x ∈ J, |a₃ x| ≤ C

end

end QOU.TaylorWoodward.TurningPoint
