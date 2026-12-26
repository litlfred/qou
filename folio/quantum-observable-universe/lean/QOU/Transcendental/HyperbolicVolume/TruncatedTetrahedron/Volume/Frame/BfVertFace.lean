import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Frame.BfFace
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Frame.BfVert
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Frame.Defs

/-!
# A tetrahedron with given angles: `Bf_vert_face`

A step of `Frame.lean`.

Archimedean step: T3 Bf_vert_face
-/

set_option autoImplicit false

open QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

variable {x : Fin 6 → ℝ}

theorem Bf_vert_face (h : ∀ i, gcof x i i < 0) (hD : gdet x < 0) (h2 : 0 < x 2 + x 3 * x 4)
    (i k : Fin 4) : Bf (vert x i) (face x k) = if i = k then -gdet x / vnorm x i else 0 := by
  rw [Bf_vert, Finset.sum_congr rfl fun j _ => by rw [Bf_face h hD h2 j k], sum_gcof_mul]
  split_ifs
  · rw [div_eq_inv_mul]
  · rw [mul_zero]

end QOU.HyperbolicVolume.TruncatedTetrahedron
