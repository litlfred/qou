/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.IsoscelesEdge.IsOpenIsoDom

set_option autoImplicit false

/-!
# Isosceles tetrahedra with a short edge: `iG_pos`
-/

namespace QOU.TaylorWoodward

open Topology Filter Set MathlibExt MathlibExt.SlowOscillation

noncomputable section

namespace IsoSpace

variable {y : IsoSpace} {K : Set IsoSpace}

theorem iG_pos (h : y ∈ isoDom) : 0 < iG y := Real.sqrt_pos.2 h.1

end IsoSpace

end

end QOU.TaylorWoodward
