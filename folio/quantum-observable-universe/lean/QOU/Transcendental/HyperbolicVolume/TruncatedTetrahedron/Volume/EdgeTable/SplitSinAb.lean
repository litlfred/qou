import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.EdgeTable.Defs

/-!
# The six edge lengths at a critical point: `Split.sin_ab`

A step of `EdgeTable.lean`.

Archimedean step: T3 Split.sin_ab
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Real TruncatedChain

theorem Split.sin_ab {a b : Fin 4 → ℝ} (h : Split a b) (i j : Fin 4) : 0 < sin (a i + b j) :=
  sin_pos_of_pos_of_lt_pi (add_pos (h.1 i) (h.2.1 j)) (h.2.2.1 i j)

end QOU.HyperbolicVolume.TruncatedTetrahedron
