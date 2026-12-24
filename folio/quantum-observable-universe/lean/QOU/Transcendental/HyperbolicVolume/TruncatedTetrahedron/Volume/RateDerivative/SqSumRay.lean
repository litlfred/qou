import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.RateDerivative.Defs

/-!
# The derivative of the growth rate: `sqSum_ray`

A step of `RateDerivative.lean`.

Archimedean step: T3 sqSum_ray
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Real Filter Topology BlochWignerLobachevsky

theorem sqSum_ray (v : Fin 6 → ℝ) (s : ℝ) (i : Fin 3) :
    sqSum (ray v s) i = 2 + s * sqSum v i := by
  simp only [sqSum, ray, Fin.sum_univ_four]; ring

end QOU.HyperbolicVolume.TruncatedTetrahedron
