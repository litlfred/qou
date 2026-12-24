/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.OrthantGaussianSymmetry
import QOU.Transcendental.TaylorWoodward.PhaseDerivative

set_option autoImplicit false

/-!
# The symmetries of the phase
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt MathlibExt.OrthantGaussian

noncomputable section

namespace EdgeSpace

variable {y : EdgeSpace}

/-! ### Symmetries -/

theorem th01 (y : EdgeSpace) : edgeAngle (swap01 y) = edgeAngle y := by
  have a : angleTop 0 (swap01 y) = angleTop 0 y := by unfold angleTop angleNum swap01; ring
  have b : faceProd (swap01 y) = faceProd y := by unfold faceProd triDet swap01; ring
  rw [edgeAngle, edgeAngle, edgeCos, edgeCos, a, b]

end EdgeSpace

end

end QOU.TaylorWoodward
