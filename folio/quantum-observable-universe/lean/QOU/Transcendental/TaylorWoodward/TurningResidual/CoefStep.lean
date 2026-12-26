/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningResidual.TwoRpowLe

set_option autoImplicit false

/-!
# The residual of the oscillating solution: `Coef.step`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set

noncomputable section

variable {J : Set ℝ} {C : ℝ} {a a₁ a₂ a₃ : ℝ → ℝ}

/-- one step of the oscillating solution -/
theorem Coef.step (H : Coef J C a a₁ a₂ a₃) (hC : 1 ≤ C) {s t e : ℝ} (hs : 0 < gap a s) (te : |t| = e)
    (hJ : ∀ x, |x - s| ≤ e → x ∈ J ∧ gap a s / 2 ≤ gap a x) {Ψ : ℝ → ℝ} (e0 : 0 < e) (hΨ : ∀ x, |x - s| ≤ e → HasDerivAt Ψ (angl a x / e) x) :
    |ampl a (s + t) / ampl a s - (1 + t / gap a s * (a s * a₁ s / 2))| ≤ 24 * C ^ 2 * (e / gap a s) ^ 2 ∧
    |Ψ (s + t) - (Ψ s + t / e * angl a s + t ^ 2 / e / gap a s * (-(a₁ s * gap a s ^ (1 / 2 : ℝ))) / 2)| ≤ 24 * C ^ 2 * (e / gap a s) ^ 2 := by
  set D := gap a s with hD
  have mem : ∀ x ∈ uIcc s (s + t), |x - s| ≤ e := fun x hx => te ▸ dist_le_of_mem hx
  have pos : ∀ x ∈ uIcc s (s + t), 0 < gap a x := fun x hx => by have := (hJ x (mem x hx)).2; linarith
  have t2 : t ^ 2 = e ^ 2 := by rw [← sq_abs, te]
  have sJ : s ∈ J := (hJ s (by simpa using e0.le)).1
  have D1 : D ≤ 1 := sub_le_self 1 (sq_nonneg (a s))
  have aD : 0 < D ^ (-(1 / 4) : ℝ) := Real.rpow_pos_of_pos hs _
  constructor
  · have T := taylor_one (f := ampl a) (s := s) (t := t) (E := 24 * C ^ 2 * D ^ (-(9 / 4) : ℝ)) (by positivity)
      (fun x hx => H.ampl_deriv (hJ x (mem x hx)).1 (pos x hx)) (fun x hx => H.ampl_deriv₂ (hJ x (mem x hx)).1 (pos x hx)) (fun x hx => by
        refine (H.ampl₂_le hC (hJ x (mem x hx)).1 (pos x hx)).trans ?_
        have := rpow_half_le hs (hJ x (mem x hx)).2 (show (-(9 / 4) : ℝ) ≤ 0 by norm_num) (two_rpow_le (n := 3) (by norm_num))
        nlinarith [mul_le_mul_of_nonneg_left this (by positivity : 0 ≤ 3 * C ^ 2)])
    rw [t2] at T
    have e1 : ampl a (s + t) / ampl a s - (1 + t / D * (a s * a₁ s / 2)) =
        (ampl a (s + t) - ampl a s - t * (a s * a₁ s / 2 * D ^ (-(5 / 4) : ℝ))) / D ^ (-(1 / 4) : ℝ) := by
      have q : D ^ (-(5 / 4) : ℝ) = D ^ (-(1 / 4) : ℝ) / D := by
        rw [← Real.rpow_sub_one hs.ne']; norm_num
      rw [q, show ampl a s = D ^ (-(1 / 4) : ℝ) from rfl]
      field_simp
      ring
    rw [e1, abs_div, abs_of_pos aD, div_le_iff₀ aD]
    refine T.trans (le_of_eq ?_)
    have q : D ^ (-(9 / 4) : ℝ) = D ^ (-(1 / 4) : ℝ) / D ^ 2 := by
      rw [← Real.rpow_natCast D 2, ← Real.rpow_sub hs]; norm_num
    rw [q]; ring
  · have T := taylor_two (f := Ψ) (f' := fun x => angl a x / e) (f'' := fun x => -(a₁ x * gap a x ^ (-(1 / 2) : ℝ)) / e) (s := s) (t := t)
      (E := 8 * C ^ 2 * D ^ (-(3 / 2) : ℝ) / e) (by positivity) (fun x hx => hΨ x (mem x hx))
      (fun x hx => (H.angl_deriv (hJ x (mem x hx)).1 (pos x hx)).div_const e) (fun x hx => (H.angl_deriv₂ (hJ x (mem x hx)).1 (pos x hx)).div_const e) (fun x hx => by
        rw [abs_div, abs_of_pos e0]
        refine div_le_div_of_nonneg_right ((H.angl₂_le hC (hJ x (mem x hx)).1 (pos x hx)).trans ?_) e0.le
        have := rpow_half_le hs (hJ x (mem x hx)).2 (show (-(3 / 2) : ℝ) ≤ 0 by norm_num) (two_rpow_le (n := 2) (by norm_num))
        nlinarith [mul_le_mul_of_nonneg_left this (by positivity : 0 ≤ 2 * C ^ 2)])
    rw [te] at T
    have q1 : D ^ (1 / 2 : ℝ) / D = D ^ (-(1 / 2) : ℝ) := by rw [← Real.rpow_sub_one hs.ne']; norm_num
    have e1 : Ψ (s + t) - (Ψ s + t / e * angl a s + t ^ 2 / e / D * (-(a₁ s * D ^ (1 / 2 : ℝ))) / 2) =
        Ψ (s + t) - Ψ s - t * (angl a s / e) - t ^ 2 / 2 * (-(a₁ s * D ^ (-(1 / 2) : ℝ)) / e) := by rw [← q1]; ring
    rw [e1]
    refine T.trans ?_
    have q2 : D ^ (-(3 / 2) : ℝ) ≤ (D ^ 2)⁻¹ := by
      rw [← Real.rpow_natCast D 2, ← Real.rpow_neg hs.le]
      exact Real.rpow_le_rpow_of_exponent_ge hs D1 (by norm_num)
    calc _ = 8 * C ^ 2 * e ^ 2 * D ^ (-(3 / 2) : ℝ) := by field_simp
      _ ≤ 8 * C ^ 2 * e ^ 2 * (D ^ 2)⁻¹ := mul_le_mul_of_nonneg_left q2 (by positivity)
      _ ≤ _ := by
        rw [div_pow, div_eq_mul_inv]
        have : 0 ≤ C ^ 2 * (e ^ 2 * (D ^ 2)⁻¹) := by positivity
        nlinarith

end

end QOU.TaylorWoodward.TurningPoint
