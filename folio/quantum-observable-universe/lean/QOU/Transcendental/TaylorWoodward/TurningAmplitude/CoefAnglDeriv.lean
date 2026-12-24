/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningAmplitude.CoefAmplDeriv₂

set_option autoImplicit false

/-!
# Amplitude and angle of a three term recurrence: `Coef.angl_deriv`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set

noncomputable section

variable {J : Set ℝ} {C : ℝ} {a a₁ a₂ a₃ : ℝ → ℝ}

variable {x : ℝ}

theorem Coef.angl_deriv (H : Coef J C a a₁ a₂ a₃) (hx : x ∈ J) (h : 0 < gap a x) :
    HasDerivAt (angl a) (-(a₁ x * gap a x ^ (-(1 / 2) : ℝ))) x := by
  have n1 : a x ≠ -1 := fun e => by rw [gap, e] at h; norm_num at h
  have n2 : a x ≠ 1 := fun e => by rw [gap, e] at h; norm_num at h
  refine ((Real.hasDerivAt_arccos n1 n2).comp x (H.d0 x hx)).congr_deriv ?_
  rw [Real.rpow_neg h.le, ← Real.sqrt_eq_rpow, gap]; ring

end

end QOU.TaylorWoodward.TurningPoint
