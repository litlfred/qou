import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Octahedron.Defs
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Octahedron.TriLeft

/-!
# The regular ideal octahedron: `tri_swap'`

A step of `Octahedron.lean`.

Archimedean step: T3 tri_swap'
-/

set_option autoImplicit false

open Complex

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain QOU.Archimedean.FiveTermProof QOU.Archimedean.BlochGroupComplex

theorem tri_swap' (u v w : ℂ) : triVol v u w = -triVol u v w := by
  by_cases h : u = v
  · rw [h, tri_left]; simp
  · rw [triVol, triVol, ← blochD_one_sub]
    have h1 : u - v ≠ 0 := sub_ne_zero.2 h
    have h2 : v - u ≠ 0 := sub_ne_zero.2 (Ne.symm h)
    congr 1
    field_simp
    ring

end QOU.HyperbolicVolume.TruncatedTetrahedron
