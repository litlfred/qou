import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Frame.Defs

/-!
# A tetrahedron with given angles: `coshL_symm`

A step of `Frame.lean`.

Archimedean step: T3 coshL_symm
-/

set_option autoImplicit false

open QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

variable {x : Fin 6 → ℝ}

theorem coshL_symm (i j : Fin 4) : coshL x i j = coshL x j i := by
  rw [coshL, coshL, gcof_symm, mul_comm (vnorm x i)]

end QOU.HyperbolicVolume.TruncatedTetrahedron
