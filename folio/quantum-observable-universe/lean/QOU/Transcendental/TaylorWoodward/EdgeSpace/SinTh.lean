/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.EdgeSpace.CosTh

set_option autoImplicit false

/-!
# EdgeSpace: `sin_th`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt

noncomputable section

namespace EdgeSpace

variable {y : EdgeSpace}

theorem sin_th : Real.sin (edgeAngle y) = sn y := Real.sin_arccos _

end EdgeSpace

end

end QOU.TaylorWoodward
