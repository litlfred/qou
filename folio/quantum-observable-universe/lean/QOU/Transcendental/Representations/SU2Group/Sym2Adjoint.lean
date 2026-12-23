import QOU.Transcendental.Representations.SU2Group

/-!
# `SU(2)` itself: its irreducible representations, Clebsch–Gordan, and `Sym²` of the adjoint

`sym2_adjoint`

Part of `QOU.Transcendental.Representations.SU2Group`.

Archimedean step: T3 `sym2_adjoint`

-- Ref: [fulton-harris1991] Fulton, Harris, "Representation Theory", Lecture 11
-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. V
-/

set_option autoImplicit false

open TensorProduct Sl2Mod

namespace QOU.SU2

/-- **`Sym²(V_1) ≅ V_0 ⊕ V_2` for `SU(2)`**: the symmetric tensors of `V_1 ⊗ V_1` are stable under
`SU(2)`, and isomorphic to `V_0 ⊕ V_2` by a map that commutes with `SU(2)`. -/
theorem sym2_adjoint :
    (∀ u : SU₂, ∀ x ∈ symSq ℂ, (spinRep 2).tprod (spinRep 2) u x ∈ symSq ℂ) ∧
    ∃ Θ : ((Fin 1 → ℂ) × (Fin 5 → ℂ)) ≃ₗ[ℂ] symSq ℂ, ∀ (u : SU₂) y,
      (Θ (spinRep 0 u y.1, spinRep 4 u y.2) : (Fin 3 → ℂ) ⊗[ℂ] (Fin 3 → ℂ)) =
        (spinRep 2).tprod (spinRep 2) u (Θ y) := by
  obtain ⟨h, Θ, hΘ⟩ := SL2.sym2_adjoint_iso (K := ℂ)
  exact ⟨fun u => h (toSL2 u), Θ, fun u => hΘ (toSL2 u)⟩

end QOU.SU2
