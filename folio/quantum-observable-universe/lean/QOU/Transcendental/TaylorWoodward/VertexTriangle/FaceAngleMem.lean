/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.VertexTriangle.SinFaceAngle

set_option autoImplicit false

/-!
# The spherical triangle at the vertex `1`: `faceAngle_mem`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open EdgeSpace MathlibExt.Spherical

noncomputable section

section

variable {x a b : ℝ}

theorem faceAngle_mem (hx : 0 < x) (hb : 0 < b) (h : 0 < triDet x a b) :
    0 < faceAngle x b a ∧ faceAngle x b a < Real.pi := by
  have := abs_lt.1 ((sq_lt_one_iff_abs_lt_one _).1 (faceAngle_sq hx hb h))
  refine ⟨Real.arccos_pos.2 this.2, lt_of_le_of_ne (Real.arccos_le_pi _) fun e => ?_⟩
  have c := cos_faceAngle hx hb h
  rw [show faceAngle x b a = Real.pi from e, Real.cos_pi] at c
  linarith [this.1]

end

end

end QOU.TaylorWoodward
