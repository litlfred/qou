/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.EdgeSpace.CsSqLt

set_option autoImplicit false

/-!
# EdgeSpace: `sn_pos`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt

noncomputable section

namespace EdgeSpace

variable {y : EdgeSpace}

theorem sn_pos (h : y ∈ edgeDom) : 0 < sn y := Real.sqrt_pos.2 (by linarith [cs_sq_lt h])

end EdgeSpace

end

end QOU.TaylorWoodward
