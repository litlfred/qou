import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Frame.Defs

/-!
# A tetrahedron with given angles: `vnorm_pos`

A step of `Frame.lean`.

Archimedean step: T3 vnorm_pos
-/

set_option autoImplicit false

open QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

variable {x : Fin 6 → ℝ}

theorem vnorm_pos (h : ∀ i, gcof x i i < 0) (hD : gdet x < 0) (i : Fin 4) : 0 < vnorm x i :=
  Real.sqrt_pos.2 (mul_pos_of_neg_of_neg (h i) hD)

end QOU.HyperbolicVolume.TruncatedTetrahedron
