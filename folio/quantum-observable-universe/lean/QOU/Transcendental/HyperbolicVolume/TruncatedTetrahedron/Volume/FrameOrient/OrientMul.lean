import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameOrient.Defs

/-!
# The dihedral angle seen from an ideal point: `orient_mul`

A step of `FrameOrient.lean`.

Archimedean step: T3 orient_mul
-/

set_option autoImplicit false

open QOU.FluidDynamics ComplexConjugate

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain IdealSchlafli

variable {x : Fin 6 → ℝ}

theorem orient_mul (h : Signs x) : 0 < orient x * det4 (vert x) := by
  unfold orient
  rcases lt_or_gt_of_ne (det4_vert_ne_zero h) with h | h
  · rw [sign_neg h]; simp [h]
  · rw [sign_pos h]; simp [h]

end QOU.HyperbolicVolume.TruncatedTetrahedron
