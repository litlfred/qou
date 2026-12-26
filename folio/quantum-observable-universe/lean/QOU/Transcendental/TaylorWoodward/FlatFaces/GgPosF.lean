/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.FlatFaces.FaceProdPosF

set_option autoImplicit false

/-!
# The recurrence where the faces are positive: `gg_posF`
-/

set_option linter.unusedVariables false

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt

noncomputable section

namespace EdgeSpace

variable {K : Set EdgeSpace} {y : EdgeSpace}

theorem gg_posF (h : y ∈ faceDom) : 0 < gg y := div_pos (Real.sqrt_pos.2 (faceProd_posF h)) (Real.sinh_pos_iff.2 h.1)

end EdgeSpace

end

end QOU.TaylorWoodward
