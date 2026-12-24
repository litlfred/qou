import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Octahedron.Defs
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Octahedron.TriEq
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Octahedron.TriLeft
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Octahedron.TriSwap
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Octahedron.TriSwapPrime

/-!
# The regular ideal octahedron: `surface_collapse`

A step of `Octahedron.lean`.

Archimedean step: T3 surface_collapse
-/

set_option autoImplicit false

open Complex

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain QOU.Archimedean.FiveTermProof QOU.Archimedean.BlochGroupComplex

/-- When opposite points of the edges coincide, the surface is that of an octahedron. -/
theorem surface_collapse {z : Fin 4 × Fin 4 → ℂ} (h : ∀ i j, z (i, j) = z (j, i)) :
    triangles z = 2 * ((triVol (z (0, 1)) (z (0, 2)) (z (1, 2)) - triVol (z (2, 3)) (z (0, 2)) (z (1, 2))) +
      (triVol (z (0, 1)) (z (1, 2)) (z (1, 3)) - triVol (z (2, 3)) (z (1, 2)) (z (1, 3))) +
      (triVol (z (0, 1)) (z (1, 3)) (z (0, 3)) - triVol (z (2, 3)) (z (1, 3)) (z (0, 3))) +
      (triVol (z (0, 1)) (z (0, 3)) (z (0, 2)) - triVol (z (2, 3)) (z (0, 3)) (z (0, 2)))) := by
  show surface (fun a b c => triVol (z a) (z b) (z c)) = _
  simp only [surface, hexagon, quad, h 1 0, h 2 0, h 3 0, h 2 1, h 3 1, h 3 2, tri_left, tri_eq]
  have e1 := tri_swap (z (0, 1)) (z (1, 2)) (z (1, 3))
  have e2 := tri_swap (z (0, 1)) (z (0, 2)) (z (0, 3))
  have e3 := tri_swap (z (0, 1)) (z (0, 2)) (z (1, 2))
  have e4 := tri_swap (z (0, 1)) (z (0, 3)) (z (1, 3))
  have e5 := tri_swap (z (2, 3)) (z (0, 2)) (z (0, 3))
  have e6 := tri_swap (z (2, 3)) (z (1, 2)) (z (1, 3))
  have e7 := tri_swap (z (2, 3)) (z (0, 3)) (z (1, 3))
  have e8 := tri_swap' (z (2, 3)) (z (1, 2)) (z (1, 3))
  have e9 := tri_swap' (z (2, 3)) (z (0, 2)) (z (0, 3))
  have e10 := tri_swap (z (1, 2)) (z (2, 3)) (z (1, 3))
  have e11 := tri_swap (z (0, 2)) (z (2, 3)) (z (0, 3))
  linarith

end QOU.HyperbolicVolume.TruncatedTetrahedron
