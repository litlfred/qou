import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameBasis
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.PlaneTurn

/-!
# The dihedral angle seen from an ideal point: `Bf_face_self`

A step of `FrameOrient.lean`.

Archimedean step: T3 Bf_face_self
-/

set_option autoImplicit false

open QOU.FluidDynamics ComplexConjugate

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain IdealSchlafli

variable {x : Fin 6 → ℝ}

theorem Bf_face_self (h : Signs x) (k : Fin 4) : Bf (face x k) (face x k) = -1 := by
  rw [Bf_face h.diag h.det h.pos]
  fin_cases k <;> rfl

end QOU.HyperbolicVolume.TruncatedTetrahedron
