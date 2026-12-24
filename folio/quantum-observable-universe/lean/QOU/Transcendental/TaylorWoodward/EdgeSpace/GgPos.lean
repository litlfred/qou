/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.EdgeSpace.SnPos

set_option autoImplicit false

/-!
# EdgeSpace: `gg_pos`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt

noncomputable section

namespace EdgeSpace

variable {y : EdgeSpace}

theorem gg_pos (h : y ∈ edgeDom) : 0 < gg y := div_pos (Real.sqrt_pos.2 (dd_pos h)) (Real.sinh_pos_iff.2 h.1)

end EdgeSpace

end

end QOU.TaylorWoodward
