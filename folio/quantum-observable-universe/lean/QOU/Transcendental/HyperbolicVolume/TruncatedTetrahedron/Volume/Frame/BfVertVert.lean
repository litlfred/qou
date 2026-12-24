import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Frame.BfVert
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Frame.BfVertFace
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Frame.Defs

/-!
# A tetrahedron with given angles: `Bf_vert_vert`

A step of `Frame.lean`.

Archimedean step: T3 Bf_vert_vert
-/

set_option autoImplicit false

open QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

variable {x : Fin 6 → ℝ}

/-- **The scalar products of the vertices.** -/
theorem Bf_vert_vert (h : ∀ i, gcof x i i < 0) (hD : gdet x < 0) (h2 : 0 < x 2 + x 3 * x 4)
    (i j : Fin 4) : Bf (vert x i) (vert x j) = coshL x i j := by
  rw [Bf_vert, Finset.sum_congr rfl fun k _ => by rw [Bf_comm (face x k), Bf_vert_face h hD h2]]
  simp only [mul_ite, mul_zero, Finset.sum_ite_eq, Finset.mem_univ, if_true]
  rw [coshL, div_eq_mul_inv, div_eq_mul_inv, mul_inv]
  ring

end QOU.HyperbolicVolume.TruncatedTetrahedron
