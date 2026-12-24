/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TetrahedronSpace.GramSwap23

set_option autoImplicit false

/-!
# The space of edge lengths of a tetrahedron and its symmetries: `triDet_comm`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set

noncomputable section

namespace EdgeSpace

theorem triDet_comm (x y z : ℝ) : triDet x y z = triDet y x z := by unfold triDet; ring

end EdgeSpace

end

end QOU.TaylorWoodward
