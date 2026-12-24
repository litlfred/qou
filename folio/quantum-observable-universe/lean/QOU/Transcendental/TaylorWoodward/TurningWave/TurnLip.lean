/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningWave.TurnLower

set_option autoImplicit false

/-!
# The oscillating solution to the right of a turning point: `Turn.lip`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate

noncomputable section

variable {C ρ c t e : ℝ} {a a₁ a₂ a₃ Ψ : ℝ → ℝ}

theorem Turn.lip (H : Turn C c ρ t a a₁ a₂ a₃) {s x : ℝ} (hs : s ∈ Icc t ρ) (hx : x ∈ Icc t ρ) : |gap a x - gap a s| ≤ 2 * C * |x - s| := by
  have sub : uIcc s (s + (x - s)) ⊆ Icc t ρ := by rw [add_sub_cancel]; exact (convex_Icc t ρ).ordConnected.uIcc_subset hs hx
  have := sub_le_of_deriv (s := s) (t := x - s) (E := 2 * C) (fun y hy => H.coef.gap_deriv (sub hy)) (fun y hy => by
    rw [abs_neg, abs_mul, abs_mul, abs_two]
    have := mul_le_mul (H.coef.b0 y (sub hy)) (H.coef.b1 y (sub hy)) (abs_nonneg _) zero_le_one
    linarith)
  rwa [add_sub_cancel] at this

end

end QOU.TaylorWoodward.TurningPoint
