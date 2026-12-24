/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningTaylor

set_option autoImplicit false

/-!
# Amplitude and angle of a three term recurrence

For the recurrence `u (n + 1) + u (n - 1) = 2 a u n` the angle is `arccos a` and the amplitude `(1 - a^2)^(-1/4)`.
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set

noncomputable section

variable {J : Set ℝ} {C : ℝ} {a a₁ a₂ a₃ : ℝ → ℝ}

/-- `1 - a ^ 2` -/
def gap (a : ℝ → ℝ) (x : ℝ) : ℝ := 1 - a x ^ 2

/-- the amplitude -/
def ampl (a : ℝ → ℝ) (x : ℝ) : ℝ := gap a x ^ (-(1 / 4) : ℝ)

/-- the angle -/
def angl (a : ℝ → ℝ) (x : ℝ) : ℝ := Real.arccos (a x)

variable {x : ℝ}

theorem Coef.gap_deriv (H : Coef J C a a₁ a₂ a₃) (hx : x ∈ J) : HasDerivAt (gap a) (-(2 * a x * a₁ x)) x := by
  refine (((H.d0 x hx).pow 2).const_sub 1).congr_deriv ?_
  simp

end

end QOU.TaylorWoodward.TurningPoint
