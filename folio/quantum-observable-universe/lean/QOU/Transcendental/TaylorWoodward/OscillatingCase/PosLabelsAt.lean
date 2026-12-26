/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.OscillatingCase.EdgeAtDiag

set_option autoImplicit false

/-!
# Taylor and Woodward, Theorem 9.0.6 (a): `pos_labelsAt`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Filter Topology MathlibExt.QuantumSixJ QOU.FluidDynamics

noncomputable section

theorem pos_labelsAt (r : ℝ) (n : Fin 4 → Fin 4 → ℕ) (k : ℕ) : Lab.pos (Real.pi / level r k) (labelsAt n k) = toSpace (edgeAt r n k) := by
  have e : ∀ a b, a ≠ b → len (Real.pi / level r k) (k * n a b) = edgeAt r n k a b := fun a b hab => by
    rw [len, edgeAt, if_neg hab]; push_cast; ring
  simp only [Lab.pos, labelsAt, toSpace]
  rw [e _ _ (by decide), e _ _ (by decide), e _ _ (by decide), e _ _ (by decide), e _ _ (by decide), e _ _ (by decide)]

end

end QOU.TaylorWoodward
