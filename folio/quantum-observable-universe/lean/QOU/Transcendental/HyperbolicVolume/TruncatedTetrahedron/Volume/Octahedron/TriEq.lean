import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Octahedron.Defs
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Octahedron.TriSwap

/-!
# The regular ideal octahedron: `tri_eq`

A step of `Octahedron.lean`.

Archimedean step: T3 tri_eq
-/

set_option autoImplicit false

open Complex

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain QOU.Archimedean.FiveTermProof QOU.Archimedean.BlochGroupComplex

theorem tri_eq (u v : ℂ) : triVol u v v = 0 := by linarith [tri_swap u v v]

end QOU.HyperbolicVolume.TruncatedTetrahedron
