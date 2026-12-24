/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.FlatAngles.Cos23

set_option autoImplicit false

/-!
# The angles of a flat tetrahedron: `top_mul₁`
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

local macro "unf" : tactic => `(tactic| simp only [gram, angleTop, angleNum, faceProd, triDet, first23, first13, first03, swap12, swap02, swap23, Real.cosh_zero, Real.sinh_sq])

/-- products of two cofactors in one row -/
theorem top_mul₁ (y : EdgeSpace) : angleTop 0 y * angleTop 0 (swap12 y) = triDet y.1 y.2.2.1 y.2.2.2.1 * angleTop 0 (first03 y) + gram y * (Real.cosh y.1 * Real.cosh y.2.2.1 - Real.cosh y.2.2.2.1) := by unf; ring

end EdgeSpace

end

end QOU.TaylorWoodward
