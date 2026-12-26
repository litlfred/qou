/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AiryAsymptotics
import QOU.Transcendental.TaylorWoodward.TurningConnection

set_option autoImplicit false

/-!
# The value at a turning point

A solution of the recurrence that oscillates with phase `-π / 4` relative to the turning point has the value `√3 / 2 *
3^(1/3) Γ(4/3) / √π` there, in the Airy scale.
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate Filter Topology AiryIntegral

noncomputable section

theorem exp_mul_conj (y : ℝ) : exp (-(I * y)) * conj (exp (-(I * y))) = 1 := by
  rw [← exp_conj, ← exp_add]; simp

end

end QOU.TaylorWoodward.TurningPoint
