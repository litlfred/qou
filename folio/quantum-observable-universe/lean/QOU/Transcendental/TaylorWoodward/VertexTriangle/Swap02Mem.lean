/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.VertexTriangle.HalfSin

set_option autoImplicit false

/-!
# The spherical triangle at the vertex `1`: `swap02_mem`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open EdgeSpace MathlibExt.Spherical

noncomputable section

namespace EdgeSpace

/-- the transposition of the vertices `0` and `2`: the first edge becomes `12` -/
def swap02 (y : EdgeSpace) : EdgeSpace := (y.2.2.2.1, y.2.2.2.2.1, y.2.2.1, y.1, y.2.1, y.2.2.2.2.2)

theorem swap02_mem {y : EdgeSpace} (h : y ∈ tetDom) : swap02 y ∈ tetDom := swap12_mem (swap01_mem (swap12_mem h))

end EdgeSpace

end

end QOU.TaylorWoodward
