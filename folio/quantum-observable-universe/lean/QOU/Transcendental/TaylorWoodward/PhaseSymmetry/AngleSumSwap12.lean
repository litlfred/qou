/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.PhaseSymmetry.ThEq

set_option autoImplicit false

/-!
# The symmetries of the phase: `angleSum_swap12`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt MathlibExt.OrthantGaussian

noncomputable section

namespace EdgeSpace

variable {y : EdgeSpace}

theorem angleSum_swap12 (y : EdgeSpace) : angleSum (swap12 y) = angleSum y := by
  have e1 : edgeAngle (first23 (swap12 y)) = edgeAngle (first13 y) := th_eq (by simp [first23, first13, swap12, swap02, swap23, swap01])
  have e2 : edgeAngle (swap12 (swap12 y)) = edgeAngle y := congrArg edgeAngle (show swap12 (swap12 y) = y from rfl)
  have e3 : edgeAngle (swap02 (swap12 y)) = edgeAngle (swap02 y) := th_eq (by simp [swap12, swap02, swap23, swap01])
  have e4 : edgeAngle (first03 (swap12 y)) = edgeAngle (first03 y) := th_eq (by simp [first03, swap12, swap02, swap23, swap01])
  have e5 : edgeAngle (first13 (swap12 y)) = edgeAngle (first23 y) := th_eq (by simp [first23, first13, swap12, swap02, swap23, swap01])
  unfold angleSum
  rw [e1, e2, e3, e4, e5]
  simp only [swap12]; ring

end EdgeSpace

end

end QOU.TaylorWoodward
