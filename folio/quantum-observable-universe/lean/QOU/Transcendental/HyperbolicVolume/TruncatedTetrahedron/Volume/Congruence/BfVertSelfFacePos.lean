import QOU.Core.HyperbolicVolume.TruncatedCorners
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Defs
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameSchlaefli
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Lorentz

/-!
# Truncated tetrahedra with the same angles are congruent: `Bf_vert_self_face_pos`

A step of `Congruence.lean`.

Archimedean step: T3 Bf_vert_self_face_pos
-/

set_option autoImplicit false

open QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

variable {x : Fin 6 → ℝ}

theorem Bf_vert_self_face_pos (h : Signs x) (i : Fin 4) : 0 < Bf (vert x i) (face x i) := by
  rw [Bf_vert_face h.diag h.det h.pos, if_pos rfl]
  exact div_pos (neg_pos.2 h.det) (vnorm_pos h.diag h.det i)

end QOU.HyperbolicVolume.TruncatedTetrahedron
