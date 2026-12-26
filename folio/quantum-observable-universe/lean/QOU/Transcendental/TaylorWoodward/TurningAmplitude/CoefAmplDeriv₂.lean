/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningAmplitude.CoefAmplDeriv

set_option autoImplicit false

/-!
# Amplitude and angle of a three term recurrence: `Coef.ampl_deriv₂`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set

noncomputable section

variable {J : Set ℝ} {C : ℝ} {a a₁ a₂ a₃ : ℝ → ℝ}

variable {x : ℝ}

theorem Coef.ampl_deriv₂ (H : Coef J C a a₁ a₂ a₃) (hx : x ∈ J) (h : 0 < gap a x) :
    HasDerivAt (fun x => a x * a₁ x / 2 * gap a x ^ (-(5 / 4) : ℝ))
      ((a₁ x ^ 2 + a x * a₂ x) / 2 * gap a x ^ (-(5 / 4) : ℝ) + 5 / 4 * (a x * a₁ x) ^ 2 * gap a x ^ (-(9 / 4) : ℝ)) x := by
  refine ((((H.d0 x hx).mul (H.d1 x hx)).div_const 2).mul ((H.gap_deriv hx).rpow_const (p := -(5 / 4)) (Or.inl h.ne'))).congr_deriv ?_
  rw [show (-(5 / 4) - 1 : ℝ) = -(9 / 4) by norm_num]
  simp only [Pi.mul_apply]
  ring

end

end QOU.TaylorWoodward.TurningPoint
