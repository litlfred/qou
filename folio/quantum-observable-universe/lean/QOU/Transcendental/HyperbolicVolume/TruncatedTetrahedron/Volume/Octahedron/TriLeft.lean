import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Octahedron.Defs

/-!
# The regular ideal octahedron: `tri_left`

A step of `Octahedron.lean`.

Archimedean step: T3 tri_left
-/

set_option autoImplicit false

open Complex

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain QOU.Archimedean.FiveTermProof QOU.Archimedean.BlochGroupComplex

theorem tri_left (u w : ℂ) : triVol u u w = 0 := by simp [triVol, blochD_zero']

end QOU.HyperbolicVolume.TruncatedTetrahedron
