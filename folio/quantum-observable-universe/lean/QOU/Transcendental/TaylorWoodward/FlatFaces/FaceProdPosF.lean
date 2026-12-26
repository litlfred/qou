/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.FlatFaces.IsOpenFaceDom

set_option autoImplicit false

/-!
# The recurrence where the faces are positive: `faceProd_posF`
-/

set_option linter.unusedVariables false

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt

noncomputable section

namespace EdgeSpace

variable {K : Set EdgeSpace} {y : EdgeSpace}

theorem faceProd_posF (h : y ∈ faceDom) : 0 < faceProd y := mul_pos h.2.1 h.2.2

end EdgeSpace

end

end QOU.TaylorWoodward
