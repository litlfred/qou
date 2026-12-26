import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameFuture.Defs

/-!
# The ideal points of the edges are finite: `expNeg_symm`

A step of `FrameFuture.lean`.

Archimedean step: T3 expNeg_symm
-/

set_option autoImplicit false

open QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

variable {x : Fin 6 → ℝ}

theorem expNeg_symm (i j : Fin 4) : expNeg x i j = expNeg x j i := by
  rw [expNeg, expNeg, coshL_symm]

end QOU.HyperbolicVolume.TruncatedTetrahedron
