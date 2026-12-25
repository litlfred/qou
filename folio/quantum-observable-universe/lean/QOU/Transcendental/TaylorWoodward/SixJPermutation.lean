/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.Defs

set_option autoImplicit false

/-!
# The `6j` symbol does not depend on the order of the four vertices
-/

namespace QOU.TaylorWoodward

open MathlibExt.QuantumSixJ

theorem sixJ_pull (q : ℝ) (σ : Equiv.Perm (Fin 4)) {n : Fin 4 → Fin 4 → ℕ} (hs : ∀ a b, n a b = n b a) :
    sixJ q (pull n σ) = sixJ q n := by
  obtain ⟨h1, h2, h3⟩ := tetra_pull (q + q⁻¹) σ hs
  rw [sixJ, sixJ, h1, h2, h3]

end QOU.TaylorWoodward
