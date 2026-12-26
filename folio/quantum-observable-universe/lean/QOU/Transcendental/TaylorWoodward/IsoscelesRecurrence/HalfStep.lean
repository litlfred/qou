/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.IsoscelesRecurrence.AngleNumIso

set_option autoImplicit false

/-!
# The symbols of isosceles tetrahedra satisfy the isosceles recurrence: `half_step`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open MathlibExt MathlibExt.QuantumSixJ IsoSpace

noncomputable section

theorem half_step (x h : ℝ) : Real.sinh (x - h) * (Real.cosh (x + h) - 1) =
    (Real.cosh x - Real.cosh h) * (Real.sinh x + Real.sinh h) := by
  rw [Real.sinh_sub, Real.cosh_add]
  linear_combination (Real.sinh x * Real.cosh x) * Real.cosh_sq h - (Real.sinh h * Real.cosh h) * Real.cosh_sq x

end

end QOU.TaylorWoodward
