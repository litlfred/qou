/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.OscillatingCase.EdgeAtSymm

set_option autoImplicit false

/-!
# Taylor and Woodward, Theorem 9.0.6 (a): `edgeAt_diag`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Filter Topology MathlibExt.QuantumSixJ QOU.FluidDynamics

noncomputable section

theorem edgeAt_diag (r : ℝ) (n : Fin 4 → Fin 4 → ℕ) (k : ℕ) (a : Fin 4) : edgeAt r n k a a = 0 := if_pos rfl

end

end QOU.TaylorWoodward
