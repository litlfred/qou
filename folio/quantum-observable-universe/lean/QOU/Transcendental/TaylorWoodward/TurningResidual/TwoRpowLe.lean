/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningResidual.RpowHalfLe

set_option autoImplicit false

/-!
# The residual of the oscillating solution: `two_rpow_le`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set

noncomputable section

variable {J : Set ℝ} {C : ℝ} {a a₁ a₂ a₃ : ℝ → ℝ}

theorem two_rpow_le {p : ℝ} {n : ℕ} (h : p ≤ n) : (2 : ℝ) ^ p ≤ 2 ^ n := by
  rw [← Real.rpow_natCast]; exact Real.rpow_le_rpow_of_exponent_le (by norm_num) h

end

end QOU.TaylorWoodward.TurningPoint
