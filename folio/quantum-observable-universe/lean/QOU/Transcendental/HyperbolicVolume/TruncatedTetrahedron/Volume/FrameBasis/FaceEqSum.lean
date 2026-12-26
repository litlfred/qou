import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameBasis.EqOfBfFace

/-!
# The faces and the vertices are bases: `face_eq_sum`

A step of `FrameBasis.lean`.

Archimedean step: T3 face_eq_sum
-/

set_option autoImplicit false

open QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

variable {x : Fin 6 → ℝ}

/-- **The faces in terms of the vertices.** -/
theorem face_eq_sum (h : Signs x) (k : Fin 4) :
    face x k = ∑ m, (mat x (-1) k m * (vnorm x m / -gdet x)) • vert x m := by
  refine eq_of_Bf_face h fun n => ?_
  rw [Bf_comm (∑ m, _), Bf_sum, Bf_face h.diag h.det h.pos]
  simp only [Bf_comm (face x n), Bf_vert_face h.diag h.det h.pos, mul_ite, mul_zero,
    Finset.sum_ite_eq', Finset.mem_univ, if_true]
  have := h.det.ne
  have := (vnorm_pos h.diag h.det n).ne'
  field_simp

end QOU.HyperbolicVolume.TruncatedTetrahedron
