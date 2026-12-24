/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningAmplitude.CoefGapDeriv

set_option autoImplicit false

/-!
# Amplitude and angle of a three term recurrence: `Coef.ampl_deriv`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set

noncomputable section

variable {J : Set ℝ} {C : ℝ} {a a₁ a₂ a₃ : ℝ → ℝ}

variable {x : ℝ}

theorem Coef.ampl_deriv (H : Coef J C a a₁ a₂ a₃) (hx : x ∈ J) (h : 0 < gap a x) :
    HasDerivAt (ampl a) (a x * a₁ x / 2 * gap a x ^ (-(5 / 4) : ℝ)) x := by
  refine ((H.gap_deriv hx).rpow_const (Or.inl h.ne')).congr_deriv ?_
  rw [show (-(1 / 4) - 1 : ℝ) = -(5 / 4) by norm_num]; ring

end

end QOU.TaylorWoodward.TurningPoint
