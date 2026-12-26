/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.PhaseSymmetry.Th01

set_option autoImplicit false

/-!
# The symmetries of the phase: `th23`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt MathlibExt.OrthantGaussian

noncomputable section

namespace EdgeSpace

variable {y : EdgeSpace}

theorem th23 (y : EdgeSpace) : edgeAngle (swap23 y) = edgeAngle y := by
  have a : angleTop 0 (swap23 y) = angleTop 0 y := by unfold angleTop angleNum swap23; ring
  have b : faceProd (swap23 y) = faceProd y := by unfold faceProd triDet swap23; ring
  rw [edgeAngle, edgeAngle, edgeCos, edgeCos, a, b]

end EdgeSpace

end

end QOU.TaylorWoodward
