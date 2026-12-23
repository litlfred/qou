import QOU.Transcendental.Representations.SU2Irreducibles.Defs

/-!
# The irreducible representations of `SU(2)` are the `V(n)`: `eq_bot_or_top`

Part of `QOU.Transcendental.Representations.SU2Irreducibles`.

Archimedean step: T3 `eq_bot_or_top`

-- Ref: [fulton-harris1991] Fulton, Harris, "Representation Theory", Lecture 11
-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. V
-/

set_option autoImplicit false

open TensorProduct Sl2Mod MeasureTheory SL2

namespace QOU.SU2

variable {G : Type*} [Group G] [TopologicalSpace G] (q : G →* SL2 ℂ)
variable {q}

namespace IsSU2

variable (h : IsSU2 q)
include h

/-- A subspace of `V(n)` stable under `G` is `0` or everything. -/
theorem eq_bot_or_top {n : ℕ} (p : Submodule ℂ (Fin (n + 1) → ℂ))
    (hp : ∀ x, ∀ v ∈ p, repV n (q x) v ∈ p) : p = ⊥ ∨ p = ⊤ := by
  have hω := Complex.isPrimitiveRoot_exp (2 * n + 2) (by omega)
  refine eq_bot_or_top_of_unitary_stable (ω := Complex.exp (2 * Real.pi * Complex.I / (2 * n + 2 : ℕ)))
    ?_ hω p fun g hg v hv => ?_
  · have : ‖Complex.exp (2 * Real.pi * Complex.I / (2 * n + 2 : ℕ))‖ = 1 :=
      hω.norm'_eq_one (by omega)
    rw [Complex.star_def, Complex.mul_conj, Complex.normSq_eq_norm_sq, this]; simp
  · obtain ⟨x, rfl⟩ := h.surj g hg
    exact hp x v hv

end IsSU2

end QOU.SU2
