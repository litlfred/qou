import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameOrient.Defs
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameOrient.EdgePtEq

/-!
# The dihedral angle seen from an ideal point: `Bf_face_zpt`

A step of `FrameOrient.lean`.

Archimedean step: T3 Bf_face_zpt
-/

set_option autoImplicit false

open QOU.FluidDynamics ComplexConjugate

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain IdealSchlafli

variable {x : Fin 6 → ℝ}

/-- The ideal points of an edge lie on the two faces that meet in it. -/
theorem Bf_face_zpt (h : Signs x) {a : Fin 4 × Fin 4} (ha : a.1 ≠ a.2) {l : Fin 4} (h1 : l ≠ a.1)
    (h2 : l ≠ a.2) : Bf (face x l) (liftB (some (idealPt x a))) = 0 := by
  have e : Bf (edgePt (vert x) (expNeg x) a) (face x l) = 0 := by
    rw [edgePt, Bf_add_left, Bf_smul_left, Bf_vert_face h.diag h.det h.pos,
      Bf_vert_face h.diag h.det h.pos, if_neg h1.symm, if_neg h2.symm, mul_zero, add_zero]
  rw [edgePt_eq h ha, Bf_smul_left] at e
  rw [Bf_comm]
  exact (mul_eq_zero.1 e).resolve_left (edgePt_snd_pos h ha).2.ne'

end QOU.HyperbolicVolume.TruncatedTetrahedron
