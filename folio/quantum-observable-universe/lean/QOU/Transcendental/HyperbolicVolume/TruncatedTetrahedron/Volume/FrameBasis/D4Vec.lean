import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameFuture

/-!
# The faces and the vertices are bases: `d4_vec`

A step of `FrameBasis.lean`.

Archimedean step: T3 d4_vec
-/

set_option autoImplicit false

open QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

theorem d4_vec (p q p' q' x x' : ℝ) : d4 (vec 1 0 0 0) (vec x p q 0) (vec x' p' q' 0) (vec 0 0 0 1) =
    p' * q - p * q' := by
  simp only [d4, vec]; ring

end QOU.HyperbolicVolume.TruncatedTetrahedron
