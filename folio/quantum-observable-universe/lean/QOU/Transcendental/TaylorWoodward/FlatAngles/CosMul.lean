/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.PhaseSymmetry
import QOU.Transcendental.TaylorWoodward.TetrahedronSpace
import QOU.Transcendental.TaylorWoodward.VertexTriangle

set_option autoImplicit false

/-!
# The angles of a flat tetrahedron

If the Gram determinant vanishes and all faces are nondegenerate, the exterior angles are `0` or `π`, and their
cosines are `p, q, r, p q, p r, q r`.
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt

noncomputable section

namespace EdgeSpace

variable {y : EdgeSpace}

/-- positive edges and faces -/
structure Faces4 (y : EdgeSpace) : Prop where
  x0 : 0 < y.1
  f0 : 0 < y.2.1
  a0 : 0 < y.2.2.1
  b0 : 0 < y.2.2.2.1
  c0 : 0 < y.2.2.2.2.1
  d0 : 0 < y.2.2.2.2.2
  t3 : 0 < triDet y.1 y.2.2.1 y.2.2.2.1
  t2 : 0 < triDet y.1 y.2.2.2.2.1 y.2.2.2.2.2
  t1 : 0 < triDet y.2.1 y.2.2.1 y.2.2.2.2.1
  t0 : 0 < triDet y.2.1 y.2.2.2.1 y.2.2.2.2.2

theorem cos_mul {A B D n₁ n₂ n₃ : ℝ} (hA : 0 < A) (hB : 0 < B) (hD : 0 < D) (h : n₁ * n₂ = A * n₃) :
    n₁ / √(A * B) * (n₂ / √(A * D)) = n₃ / √(B * D) := by
  have a := Real.sqrt_pos.2 hA
  have b := Real.sqrt_pos.2 hB
  have d := Real.sqrt_pos.2 hD
  have e := Real.mul_self_sqrt hA.le
  rw [Real.sqrt_mul hA.le, Real.sqrt_mul hA.le, Real.sqrt_mul hB.le]
  field_simp
  rw [h, sq, e]

end EdgeSpace

end

end QOU.TaylorWoodward
