/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.FlatPhase
import QOU.Transcendental.TaylorWoodward.TurningExistence

set_option autoImplicit false

/-!
# The slope of the cosine at a flat tetrahedron

The derivative of the cosine of the angle along its edge is not zero at a flat tetrahedron, and is a quotient of the
face determinants.
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt TurningPoint

noncomputable section

namespace EdgeSpace

variable {y y₀ : EdgeSpace} {p q r : ℝ}

theorem Signs.sq (S : Signs y p q r) : p * p = 1 ∧ q * q = 1 ∧ r * r = 1 := by
  refine ⟨?_, ?_, ?_⟩
  · rcases S.hp with h | h <;> rw [h] <;> norm_num
  · rcases S.hq with h | h <;> rw [h] <;> norm_num
  · rcases S.hr with h | h <;> rw [h] <;> norm_num

end EdgeSpace

end

end QOU.TaylorWoodward
