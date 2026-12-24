import Mathlib.Topology.Constructions

/-!
# SimplexGluing: closed maps out of finitely many pieces

* `isClosedMap_of_finite_sigma`: a map out of a disjoint union of finitely many spaces is closed if it is closed on
  each of them.

Archimedean step: T3 `isClosedMap_of_finite_sigma`
-/

set_option autoImplicit false

open Set

namespace QOU.Core.SimplexGluing

/-- A map out of finitely many pieces is closed if it is closed on each piece. -/
theorem isClosedMap_of_finite_sigma {S X : Type*} [Finite S] {A : S → Type*} [∀ s, TopologicalSpace (A s)]
    [TopologicalSpace X] {f : (Σ s, A s) → X} (hf : ∀ s, IsClosedMap fun a => f ⟨s, a⟩) :
    ∀ U : Set (Σ s, A s), IsClosed U → IsClosed (f '' U) := by
  intro U hU
  have e : f '' U = ⋃ s, (fun a => f ⟨s, a⟩) '' (Sigma.mk s ⁻¹' U) := by
    ext x
    constructor
    · rintro ⟨⟨s, a⟩, h, rfl⟩; exact mem_iUnion.2 ⟨s, a, h, rfl⟩
    · intro h
      obtain ⟨s, a, ha, rfl⟩ := mem_iUnion.1 h
      exact ⟨⟨s, a⟩, ha, rfl⟩
  rw [e]
  exact isClosed_iUnion_of_finite fun s => hf s _ (hU.preimage continuous_sigmaMk)

end QOU.Core.SimplexGluing
