/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.VertexTriangle.HalfCos

set_option autoImplicit false

/-!
# The spherical triangle at the vertex `1`: `half_sin`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open EdgeSpace MathlibExt.Spherical

noncomputable section

section

variable {x a b : ℝ}

theorem half_sin (hx : 0 < x) (hb : 0 < b) (h : 0 < triDet x a b) :
    Real.sin (faceAngle x b a / 2) =
      √(Real.sinh ((x + a - b) / 2) * Real.sinh ((a + b - x) / 2) / (Real.sinh x * Real.sinh b)) := by
  have m := faceAngle_mem hx hb h
  have s := mul_pos (Real.sinh_pos_iff.2 hx) (Real.sinh_pos_iff.2 hb)
  rw [← Real.sqrt_sq (Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)).le]
  congr 1
  have k := sinh_mul_sinh ((x + a - b) / 2) ((a + b - x) / 2)
  rw [show (x + a - b) / 2 + (a + b - x) / 2 = a by ring, show (x + a - b) / 2 - (a + b - x) / 2 = x - b by ring] at k
  rw [Real.sin_sq, Real.cos_sq, show 2 * (faceAngle x b a / 2) = faceAngle x b a by ring, cos_faceAngle hx hb h, k, Real.cosh_sub]
  field_simp; ring

end

end

end QOU.TaylorWoodward
