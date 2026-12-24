import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.EdgeTable.Defs

/-!
# The six edge lengths at a critical point: `Split.sin_a`

A step of `EdgeTable.lean`.

Archimedean step: T3 Split.sin_a
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Real TruncatedChain

theorem Split.sin_a {a b : Fin 4 → ℝ} (h : Split a b) (i : Fin 4) : 0 < sin (a i) :=
  sin_pos_of_pos_of_lt_pi (h.1 i) (by linarith [h.2.1 0, h.2.2.1 i 0])

end QOU.HyperbolicVolume.TruncatedTetrahedron
