/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.EdgeSpace.IsOpenDom

set_option autoImplicit false

/-!
# EdgeSpace: `dd_pos`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt

noncomputable section

namespace EdgeSpace

variable {y : EdgeSpace}

theorem dd_pos (h : y ∈ edgeDom) : 0 < faceProd y := mul_pos h.2.1 h.2.2.1

end EdgeSpace

end

end QOU.TaylorWoodward
