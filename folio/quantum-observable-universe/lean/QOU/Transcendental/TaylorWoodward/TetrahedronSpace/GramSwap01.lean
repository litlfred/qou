/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TetrahedronSpace.GramSwap12

set_option autoImplicit false

/-!
# The space of edge lengths of a tetrahedron and its symmetries: `gram_swap01`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set

noncomputable section

namespace EdgeSpace

theorem gram_swap01 (y : EdgeSpace) : gram (swap01 y) = gram y := by unfold gram swap01; ring

end EdgeSpace

end

end QOU.TaylorWoodward
