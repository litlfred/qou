/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.VertexTriangle.CosFaceAngle

set_option autoImplicit false

/-!
# The spherical triangle at the vertex `1`: `sin_faceAngle`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open EdgeSpace MathlibExt.Spherical

noncomputable section

section

variable {x a b : ℝ}

theorem sin_faceAngle (hx : 0 < x) (hb : 0 < b) (h : 0 < triDet x a b) :
    Real.sin (faceAngle x b a) = √(triDet x a b) / (Real.sinh x * Real.sinh b) := by
  have s := mul_pos (Real.sinh_pos_iff.2 hx) (Real.sinh_pos_iff.2 hb)
  rw [faceAngle, Real.sin_arccos, ← Real.sqrt_sq s.le, ← Real.sqrt_div h.le, Real.sqrt_sq s.le]
  congr 1
  have h1 := Real.sinh_sq x
  have h2 := Real.sinh_sq b
  rw [div_pow, eq_div_iff (by positivity), sub_mul, div_mul_cancel₀ _ (by positivity), mul_pow, h1, h2]
  unfold triDet; ring

end

end

end QOU.TaylorWoodward
