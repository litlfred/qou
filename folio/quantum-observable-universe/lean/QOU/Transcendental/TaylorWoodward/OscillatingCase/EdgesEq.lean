/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.OscillatingCase.Statement

set_option autoImplicit false

/-!
# Taylor and Woodward, Theorem 9.0.6 (a): `edges_eq`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Filter Topology MathlibExt.QuantumSixJ QOU.FluidDynamics

noncomputable section

/-! ### Translation -/

/-- the six lengths -/
def toSpace (l : Fin 4 → Fin 4 → ℝ) : EdgeSpace := (l 0 1, l 2 3, l 0 2, l 1 2, l 0 3, l 1 3)

theorem edges_eq {l : Fin 4 → Fin 4 → ℝ} {p : Fin 4 → H3} (h : HasEdges l p) : edges p = toSpace l := by
  simp only [edges, toSpace, h _ _]

end

end QOU.TaylorWoodward
