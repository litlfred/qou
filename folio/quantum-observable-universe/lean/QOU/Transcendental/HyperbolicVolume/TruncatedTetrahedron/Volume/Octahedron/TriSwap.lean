import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Octahedron.Defs

/-!
# The regular ideal octahedron: `tri_swap`

A step of `Octahedron.lean`.

Archimedean step: T3 tri_swap
-/

set_option autoImplicit false

open Complex

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain QOU.Archimedean.FiveTermProof QOU.Archimedean.BlochGroupComplex

theorem tri_swap (u v w : ℂ) : triVol u w v = -triVol u v w := by
  rw [triVol, triVol, ← blochD_inv, inv_div]

end QOU.HyperbolicVolume.TruncatedTetrahedron
