/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TetrahedronSpace
import QOU.Transcendental.TaylorWoodward.DelambreAnalogies

set_option autoImplicit false

/-!
# The spherical triangle at the vertex `1`

Its sides are the face angles at `1` and its exterior angles are the exterior dihedral angles at the edges
`01`, `12`, `13` (`link`). The half-angles of the sides are the coefficients of the relations between
neighbouring labels, and Delambre's analogies give the identities `vertex_up` and `vertex_down`.
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open EdgeSpace MathlibExt.Spherical

noncomputable section

/-- the angle between the sides `x` and `b` of the triangle with third side `a` -/
def faceAngle (x b a : ℝ) : ℝ := Real.arccos ((Real.cosh x * Real.cosh b - Real.cosh a) / (Real.sinh x * Real.sinh b))

section

variable {x a b : ℝ}

theorem faceAngle_sq (hx : 0 < x) (hb : 0 < b) (h : 0 < triDet x a b) :
    ((Real.cosh x * Real.cosh b - Real.cosh a) / (Real.sinh x * Real.sinh b)) ^ 2 < 1 := by
  have s := mul_pos (Real.sinh_pos_iff.2 hx) (Real.sinh_pos_iff.2 hb)
  rw [div_pow, div_lt_one (by positivity), mul_pow, Real.sinh_sq, Real.sinh_sq]
  unfold triDet at h
  nlinarith

end

end

end QOU.TaylorWoodward
