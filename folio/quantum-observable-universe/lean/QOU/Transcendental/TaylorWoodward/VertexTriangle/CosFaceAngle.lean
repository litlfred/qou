/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.VertexTriangle.FaceAngleSq

set_option autoImplicit false

/-!
# The spherical triangle at the vertex `1`: `cos_faceAngle`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open EdgeSpace MathlibExt.Spherical

noncomputable section

section

variable {x a b : ℝ}

theorem cos_faceAngle (hx : 0 < x) (hb : 0 < b) (h : 0 < triDet x a b) :
    Real.cos (faceAngle x b a) = (Real.cosh x * Real.cosh b - Real.cosh a) / (Real.sinh x * Real.sinh b) := by
  have := abs_lt.1 ((sq_lt_one_iff_abs_lt_one _).1 (faceAngle_sq hx hb h))
  exact Real.cos_arccos this.1.le this.2.le

end

end

end QOU.TaylorWoodward
