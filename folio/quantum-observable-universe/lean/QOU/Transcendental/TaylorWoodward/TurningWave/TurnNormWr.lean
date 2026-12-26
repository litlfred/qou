/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningWave.SinPhase

set_option autoImplicit false

/-!
# The oscillating solution to the right of a turning point: `Turn.norm_wr`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate

noncomputable section

variable {C ρ c t e : ℝ} {a a₁ a₂ a₃ Ψ : ℝ → ℝ}

theorem Turn.norm_wr (H : Turn C c ρ t a a₁ a₂ a₃) (hΨ : Phase e t ρ a Ψ) (e0 : 0 < e) {s : ℝ} (h1 : e < s - t) (h2 : s + e < ρ)
    (h3 : 4 * C * e ≤ gap a s) : 1 ≤ ‖wr (conj (wave a Ψ s)) (conj (wave a Ψ (s + e))) (wave a Ψ s) (wave a Ψ (s + e))‖ ∧
      ampl a (s + e) ≤ 2 * ampl a s := by
  have hC := H.hC
  have D0 : 0 < gap a s := by nlinarith
  have hn := H.near e0 h1.le h2.le h3
  obtain ⟨x, hx, hs⟩ := sin_phase hΨ e0 (by linarith) h2
  have h4 := (hn (s + e) (by rw [add_sub_cancel_left, abs_of_pos e0])).2
  have h5 := (hn x (by rw [abs_of_pos (by linarith [hx.1])]; linarith [hx.2])).2
  have mem : s ∈ Icc t ρ := ⟨by linarith, by linarith⟩
  have h6 : gap a (s + e) ≤ 2 * gap a s := by
    have := (abs_le.1 (H.lip mem (x := s + e) ⟨by linarith, h2.le⟩)).2
    rw [add_sub_cancel_left, abs_of_pos e0] at this
    linarith
  have D1 : 0 < gap a (s + e) := by linarith
  constructor
  · rw [wr_wave, norm_mul, norm_mul, norm_I, norm_real, Real.norm_eq_abs, hs]
    have p1 := ampl_pos D0
    have p2 := ampl_pos D1
    have p3 : 0 ≤ gap a x ^ (1 / 2 : ℝ) := Real.rpow_nonneg (by linarith) _
    rw [abs_of_nonneg (by positivity)]
    have q1 : (2 * gap a s) ^ (-(1 / 4) : ℝ) ≤ ampl a (s + e) := Real.rpow_le_rpow_of_nonpos D1 h6 (by norm_num)
    have q2 : (gap a s / 2) ^ (1 / 2 : ℝ) ≤ gap a x ^ (1 / 2 : ℝ) := Real.rpow_le_rpow (by linarith) h5 (by norm_num)
    have q3 : ampl a s * (2 * gap a s) ^ (-(1 / 4) : ℝ) * (gap a s / 2) ^ (1 / 2 : ℝ) = 2 ^ (-(3 / 4) : ℝ) := by
      rw [ampl, Real.mul_rpow (by norm_num) D0.le, Real.div_rpow D0.le (by norm_num)]
      have z1 : gap a s ^ (-(1 / 4) : ℝ) * gap a s ^ (-(1 / 4) : ℝ) * gap a s ^ (1 / 2 : ℝ) = 1 := by
        rw [← Real.rpow_add D0, ← Real.rpow_add D0]; norm_num
      have z2 : (2 : ℝ) ^ (-(1 / 4) : ℝ) / 2 ^ (1 / 2 : ℝ) = 2 ^ (-(3 / 4) : ℝ) := by rw [← Real.rpow_sub (by norm_num)]; norm_num
      rw [← z2]
      linear_combination (2 : ℝ) ^ (-(1 / 4) : ℝ) / 2 ^ (1 / 2 : ℝ) * z1
    have q4 : (2 : ℝ) ^ (-1 : ℝ) ≤ 2 ^ (-(3 / 4) : ℝ) := Real.rpow_le_rpow_of_exponent_le (by norm_num) (by norm_num)
    rw [Real.rpow_neg_one] at q4
    have := mul_le_mul (mul_le_mul_of_nonneg_left q1 p1.le) q2 (Real.rpow_nonneg (by linarith) _) (by positivity)
    rw [q3] at this
    norm_num
    linarith
  · have := rpow_half_le D0 h4 (show (-(1 / 4) : ℝ) ≤ 0 by norm_num) (two_rpow_le (n := 1) (by norm_num))
    rwa [pow_one] at this

end

end QOU.TaylorWoodward.TurningPoint
