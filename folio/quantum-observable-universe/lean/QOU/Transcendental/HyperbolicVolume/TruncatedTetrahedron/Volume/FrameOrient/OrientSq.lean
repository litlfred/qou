import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameOrient.Defs

/-!
# The dihedral angle seen from an ideal point: `orient_sq`

A step of `FrameOrient.lean`.

Archimedean step: T3 orient_sq
-/

set_option autoImplicit false

open QOU.FluidDynamics ComplexConjugate

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain IdealSchlafli

variable {x : Fin 6 → ℝ}

theorem orient_sq (h : Signs x) : orient x ^ 2 = 1 := by
  unfold orient
  rcases lt_or_gt_of_ne (det4_vert_ne_zero h) with h | h
  · rw [sign_neg h]; simp
  · rw [sign_pos h]; simp

end QOU.HyperbolicVolume.TruncatedTetrahedron
