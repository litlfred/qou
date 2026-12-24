import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.RateDerivative.Defs
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.RateDerivative.SqSumRay

/-!
# The derivative of the growth rate: `qOf_ray`

A step of `RateDerivative.lean`.

Archimedean step: T3 qOf_ray
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Real Filter Topology BlochWignerLobachevsky

theorem qOf_ray (v : Fin 6 → ℝ) (s : ℝ) (j : Fin 4) : qOf (ray v s) j = 2 + s * qVel v j := by
  fin_cases j
  · exact sqSum_ray v s 0
  · exact sqSum_ray v s 1
  · exact sqSum_ray v s 2
  · show (2 : ℝ) = 2 + s * 0; ring

end QOU.HyperbolicVolume.TruncatedTetrahedron
