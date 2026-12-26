import QOU.Transcendental.MathlibExt.RealizationAttach.ExistsPoint

/-!
# RealizationAttach: `isClosed_iff_attach`

* `isClosed_iff_attach`

Archimedean step: T3 `isClosed_iff_attach`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

variable {F K : SSet.{u}} {n m l : ℕ}

namespace IsAttach

variable {f : F ⟶ K} {y : K _⦋m⦌} (h : IsAttach f y)

include h

theorem isClosed_iff_attach (C : Set (toTop.obj K)) :
    IsClosed C ↔ IsClosed (toTop.map f ⁻¹' C) ∧ IsClosed (pointOf y ⁻¹' C) := by
  constructor
  · exact fun hC => ⟨hC.preimage (toTop.map f).hom.continuous,
      hC.preimage (charMap y).hom.continuous⟩
  · rintro ⟨h₁, h₂⟩
    rw [isClosed_iff]
    intro n x
    rcases h.cover n x with ⟨a, rfl⟩ | ⟨τ, _, rfl⟩
    · have : pointOf (f.app _ a) ⁻¹' C = pointOf a ⁻¹' (toTop.map f ⁻¹' C) := by
        ext t
        rw [Set.mem_preimage, Set.mem_preimage, Set.mem_preimage, toTop_map_pointOf]
      rw [this]
      exact h₁.preimage (charMap a).hom.continuous
    · have : pointOf (K.map τ.op y) ⁻¹' C = push τ ⁻¹' (pointOf y ⁻¹' C) := by
        ext t
        rw [Set.mem_preimage, Set.mem_preimage, Set.mem_preimage, pointOf_map]
      rw [this]
      exact h₂.preimage (SimplexCategory.toTop.map τ).hom.continuous

end IsAttach

end SSet
