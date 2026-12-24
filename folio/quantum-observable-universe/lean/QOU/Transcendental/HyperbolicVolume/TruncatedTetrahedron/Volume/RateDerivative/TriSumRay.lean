import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.RateDerivative.Defs

/-!
# The derivative of the growth rate: `triSum_ray`

A step of `RateDerivative.lean`.

Archimedean step: T3 triSum_ray
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Real Filter Topology BlochWignerLobachevsky

theorem triSum_ray (v : Fin 6 → ℝ) (s : ℝ) (i : Fin 4) :
    triSum (ray v s) i = 3 / 2 + s * triSum v i := by
  simp only [triSum, ray, Fin.sum_univ_three]; ring

end QOU.HyperbolicVolume.TruncatedTetrahedron
