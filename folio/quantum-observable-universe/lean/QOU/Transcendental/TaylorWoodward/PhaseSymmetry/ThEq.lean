/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.PhaseSymmetry.GvolSwap23

set_option autoImplicit false

/-!
# The symmetries of the phase: `th_eq`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt MathlibExt.OrthantGaussian

noncomputable section

namespace EdgeSpace

variable {y : EdgeSpace}

/-- the symmetries of the edge -/
theorem th_eq {y z : EdgeSpace} (h : z = y ∨ z = swap01 y ∨ z = swap23 y ∨ z = swap01 (swap23 y)) : edgeAngle z = edgeAngle y := by
  rcases h with rfl | rfl | rfl | rfl
  · rfl
  · exact th01 y
  · exact th23 y
  · rw [th01, th23]

end EdgeSpace

end

end QOU.TaylorWoodward
