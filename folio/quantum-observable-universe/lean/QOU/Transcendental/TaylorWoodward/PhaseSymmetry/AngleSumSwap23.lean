/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.PhaseSymmetry.AngleSumSwap01

set_option autoImplicit false

/-!
# The symmetries of the phase: `angleSum_swap23`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt MathlibExt.OrthantGaussian

noncomputable section

namespace EdgeSpace

variable {y : EdgeSpace}

theorem angleSum_swap23 (y : EdgeSpace) : angleSum (swap23 y) = angleSum y := by
  have e0 : edgeAngle (swap23 y) = edgeAngle y := th23 y
  have e1 : edgeAngle (first23 (swap23 y)) = edgeAngle (first23 y) := th_eq (by simp [first23, first13, swap12, swap02, swap23, swap01])
  have e2 : edgeAngle (swap12 (swap23 y)) = edgeAngle (first03 y) := congrArg edgeAngle (show swap12 (swap23 y) = (first03 y) from rfl)
  have e3 : edgeAngle (swap02 (swap23 y)) = edgeAngle (first13 y) := congrArg edgeAngle (show swap02 (swap23 y) = (first13 y) from rfl)
  have e4 : edgeAngle (first03 (swap23 y)) = edgeAngle (swap12 y) := congrArg edgeAngle (show first03 (swap23 y) = (swap12 y) from rfl)
  have e5 : edgeAngle (first13 (swap23 y)) = edgeAngle (swap02 y) := congrArg edgeAngle (show first13 (swap23 y) = (swap02 y) from rfl)
  unfold angleSum
  rw [e0, e1, e2, e3, e4, e5]
  simp only [swap23]; ring

end EdgeSpace

end

end QOU.TaylorWoodward
