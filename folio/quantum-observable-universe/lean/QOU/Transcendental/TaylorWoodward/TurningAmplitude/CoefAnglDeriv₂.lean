/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningAmplitude.CoefAnglDeriv

set_option autoImplicit false

/-!
# Amplitude and angle of a three term recurrence: `Coef.angl_deriv₂`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set

noncomputable section

variable {J : Set ℝ} {C : ℝ} {a a₁ a₂ a₃ : ℝ → ℝ}

variable {x : ℝ}

theorem Coef.angl_deriv₂ (H : Coef J C a a₁ a₂ a₃) (hx : x ∈ J) (h : 0 < gap a x) :
    HasDerivAt (fun x => -(a₁ x * gap a x ^ (-(1 / 2) : ℝ)))
      (-(a₂ x * gap a x ^ (-(1 / 2) : ℝ) + a x * a₁ x ^ 2 * gap a x ^ (-(3 / 2) : ℝ))) x := by
  refine ((H.d1 x hx).mul ((H.gap_deriv hx).rpow_const (p := -(1 / 2)) (Or.inl h.ne'))).neg.congr_deriv ?_
  rw [show (-(1 / 2) - 1 : ℝ) = -(3 / 2) by norm_num]
  ring

end

end QOU.TaylorWoodward.TurningPoint
