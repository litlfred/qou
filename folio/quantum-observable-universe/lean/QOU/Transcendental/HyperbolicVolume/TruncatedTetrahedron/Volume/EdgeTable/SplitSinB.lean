import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.EdgeTable.Defs

/-!
# The six edge lengths at a critical point: `Split.sin_b`

A step of `EdgeTable.lean`.

Archimedean step: T3 Split.sin_b
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Real TruncatedChain

theorem Split.sin_b {a b : Fin 4 → ℝ} (h : Split a b) (j : Fin 4) : 0 < sin (b j) :=
  sin_pos_of_pos_of_lt_pi (h.2.1 j) (by linarith [h.1 0, h.2.2.1 0 j])

end QOU.HyperbolicVolume.TruncatedTetrahedron
