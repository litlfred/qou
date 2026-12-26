/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.FlatAngles.Cos13

set_option autoImplicit false

/-!
# The angles of a flat tetrahedron: `cos23`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt

noncomputable section

namespace EdgeSpace

variable {y : EdgeSpace}

local macro "cos_form" : tactic => `(tactic| (
  simp only [edgeCos, angleTop, angleNum, faceProd, triDet, first23, first13, first03, swap12, swap02, swap23, Real.cosh_zero]
  congr 1 <;> first | ring1 | (congr 1; ring1)))

theorem cos23 (y : EdgeSpace) : edgeCos (first23 y) = angleTop 0 (first23 y) / √(triDet y.2.1 y.2.2.1 y.2.2.2.2.1 * triDet y.2.1 y.2.2.2.1 y.2.2.2.2.2) := by cos_form

end EdgeSpace

end

end QOU.TaylorWoodward
