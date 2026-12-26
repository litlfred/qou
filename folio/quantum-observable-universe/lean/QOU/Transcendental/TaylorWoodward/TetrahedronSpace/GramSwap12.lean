/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TetrahedronSpace.Jacobi

set_option autoImplicit false

/-!
# The space of edge lengths of a tetrahedron and its symmetries: `gram_swap12`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set

noncomputable section

namespace EdgeSpace

/-- the transposition of the vertices `1` and `2` -/
def swap12 (y : EdgeSpace) : EdgeSpace := (y.2.2.1, y.2.2.2.2.2, y.1, y.2.2.2.1, y.2.2.2.2.1, y.2.1)

/-- the transposition of the vertices `0` and `1` -/
def swap01 (y : EdgeSpace) : EdgeSpace := (y.1, y.2.1, y.2.2.2.1, y.2.2.1, y.2.2.2.2.2, y.2.2.2.2.1)

/-- the transposition of the vertices `2` and `3` -/
def swap23 (y : EdgeSpace) : EdgeSpace := (y.1, y.2.1, y.2.2.2.2.1, y.2.2.2.2.2, y.2.2.1, y.2.2.2.1)

theorem gram_swap12 (y : EdgeSpace) : gram (swap12 y) = gram y := by unfold gram swap12; ring

end EdgeSpace

end

end QOU.TaylorWoodward
