/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TetrahedronSpace.GramSwap01

set_option autoImplicit false

/-!
# The space of edge lengths of a tetrahedron and its symmetries: `gram_swap23`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set

noncomputable section

namespace EdgeSpace

theorem gram_swap23 (y : EdgeSpace) : gram (swap23 y) = gram y := by unfold gram swap23; ring

end EdgeSpace

end

end QOU.TaylorWoodward
