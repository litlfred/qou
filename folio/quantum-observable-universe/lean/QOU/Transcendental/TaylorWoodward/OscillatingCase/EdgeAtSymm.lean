/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.OscillatingCase.AngleSumEq

set_option autoImplicit false

/-!
# Taylor and Woodward, Theorem 9.0.6 (a): `edgeAt_symm`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Filter Topology MathlibExt.QuantumSixJ QOU.FluidDynamics

noncomputable section

theorem edgeAt_symm {r : ℝ} {n : Fin 4 → Fin 4 → ℕ} (h : ∀ a b, n a b = n b a) (k : ℕ) (a b : Fin 4) : edgeAt r n k a b = edgeAt r n k b a := by
  unfold edgeAt; rw [h a b]; simp only [eq_comm]

end

end QOU.TaylorWoodward
