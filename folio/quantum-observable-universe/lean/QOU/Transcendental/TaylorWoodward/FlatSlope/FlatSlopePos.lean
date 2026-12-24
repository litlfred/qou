/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.FlatSlope.SignsSq

set_option autoImplicit false

/-!
# The slope of the cosine at a flat tetrahedron: `flatSlope_pos`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt TurningPoint

noncomputable section

namespace EdgeSpace

variable {y y₀ : EdgeSpace} {p q r : ℝ}

/-- the absolute slope of the cosine at a flat tetrahedron -/
def flatSlope (y : EdgeSpace) : ℝ := Real.sinh y.1 ^ 3 * √(triDet y.2.1 y.2.2.1 y.2.2.2.2.1 * triDet y.2.1 y.2.2.2.1 y.2.2.2.2.2) / faceProd y

theorem flatSlope_pos (F : Faces4 y) : 0 < flatSlope y := by
  have := Real.sinh_pos_iff.2 F.x0
  have := faceProd_posF F.dom
  have := Real.sqrt_pos.2 (mul_pos F.t1 F.t0)
  unfold flatSlope; positivity

end EdgeSpace

end

end QOU.TaylorWoodward
