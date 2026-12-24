/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.VertexTriangle.FaceAngleMem

set_option autoImplicit false

/-!
# The spherical triangle at the vertex `1`: `half_cos`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open EdgeSpace MathlibExt.Spherical

noncomputable section

section

variable {x a b : ℝ}

theorem half_cos (hx : 0 < x) (hb : 0 < b) (h : 0 < triDet x a b) :
    Real.cos (faceAngle x b a / 2) =
      √(Real.sinh ((x + b + a) / 2) * Real.sinh ((x + b - a) / 2) / (Real.sinh x * Real.sinh b)) := by
  have m := faceAngle_mem hx hb h
  have s := mul_pos (Real.sinh_pos_iff.2 hx) (Real.sinh_pos_iff.2 hb)
  rw [← Real.sqrt_sq (Real.cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩).le]
  congr 1
  have k := sinh_mul_sinh ((x + b + a) / 2) ((x + b - a) / 2)
  rw [show (x + b + a) / 2 + (x + b - a) / 2 = x + b by ring, show (x + b + a) / 2 - (x + b - a) / 2 = a by ring] at k
  rw [Real.cos_sq, show 2 * (faceAngle x b a / 2) = faceAngle x b a by ring, cos_faceAngle hx hb h, k, Real.cosh_add]
  field_simp; ring

end

end

end QOU.TaylorWoodward
