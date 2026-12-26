import Mathlib.Topology.Constructions

/-!
# SimplexGluing: continuity on two closed pieces

* `continuous_of_pieces`: a map on a part of `X` is continuous if it is so on two pieces that cover `X`, given by
  closed maps.

Archimedean step: T3 `continuous_of_pieces`
-/

set_option autoImplicit false

open Set Topology

namespace QOU.Core.SimplexGluing

/-- A map on a part of `X` is continuous if it is so on two closed pieces. -/
theorem continuous_of_pieces {A B X Q : Type*} [TopologicalSpace A] [TopologicalSpace B]
    [TopologicalSpace X] [TopologicalSpace Q] {p₁ : A → X} {p₂ : B → X} (h₁ : IsClosedMap p₁)
    (h₂ : IsClosedMap p₂) (hs : ∀ x, x ∈ range p₁ ∨ x ∈ range p₂) {S : Set X} {f : S → Q}
    (c₁ : Continuous fun w : {w // p₁ w ∈ S} => f ⟨p₁ w, w.2⟩)
    (c₂ : Continuous fun w : {w // p₂ w ∈ S} => f ⟨p₂ w, w.2⟩) : Continuous f := by
  refine continuous_iff_isClosed.2 fun U hU => ?_
  obtain ⟨V₁, v₁, e₁⟩ := isClosed_induced_iff.1 (hU.preimage c₁)
  obtain ⟨V₂, v₂, e₂⟩ := isClosed_induced_iff.1 (hU.preimage c₂)
  refine isClosed_induced_iff.2 ⟨p₁ '' V₁ ∪ p₂ '' V₂, (h₁ _ v₁).union (h₂ _ v₂), ?_⟩
  have k₁ : ∀ w (hw : p₁ w ∈ S), w ∈ V₁ ↔ f ⟨p₁ w, hw⟩ ∈ U := fun w hw => Set.ext_iff.1 e₁ ⟨w, hw⟩
  have k₂ : ∀ w (hw : p₂ w ∈ S), w ∈ V₂ ↔ f ⟨p₂ w, hw⟩ ∈ U := fun w hw => Set.ext_iff.1 e₂ ⟨w, hw⟩
  ext ⟨x, hx⟩
  constructor
  · rintro (⟨w, hw, rfl⟩ | ⟨w, hw, rfl⟩)
    · exact (k₁ w hx).1 hw
    · exact (k₂ w hx).1 hw
  · intro h
    rcases hs x with ⟨w, rfl⟩ | ⟨w, rfl⟩
    · exact .inl ⟨w, (k₁ w hx).2 h, rfl⟩
    · exact .inr ⟨w, (k₂ w hx).2 h, rfl⟩

end QOU.Core.SimplexGluing
