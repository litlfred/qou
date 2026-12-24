import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Frame.Defs

/-!
# A tetrahedron with given angles: `coordA_pos`

A step of `Frame.lean`.

Archimedean step: T3 coordA_pos
-/

set_option autoImplicit false

open QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

variable {x : Fin 6 → ℝ}

theorem coordA_pos (h : ∀ i, gcof x i i < 0) (h2 : 0 < x 2 + x 3 * x 4) : 0 < coordA x :=
  add_pos h2 (Real.sqrt_pos.2 (neg_pos.2 (h 3)))

end QOU.HyperbolicVolume.TruncatedTetrahedron
