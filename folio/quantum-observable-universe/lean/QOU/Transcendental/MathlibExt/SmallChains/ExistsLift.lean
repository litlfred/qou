import QOU.Transcendental.MathlibExt.SmallChains.MapMemSmallRange

/-!
# SmallChains: `exists_lift`

* `exists_lift`: a small simplex comes from a member of the family.

Archimedean step: T3 `exists_lift`
-/

open CategoryTheory Opposite Simplicial Limits

universe u

namespace TopCat

variable {k : Type u} [Ring k] {X : TopCat.{u}}

/-- A small simplex comes from a member of the family. -/
theorem exists_lift {U : Set X} {n : ℕ} (f : simplex.{u} n ⟶ X) (h : ∀ t, f t ∈ U) :
    ∃ g : simplex.{u} n ⟶ of U, g ≫ (subι U) = f :=
  ⟨ofHom ⟨fun t => ⟨f t, h t⟩, f.hom.continuous.subtype_mk _⟩, rfl⟩

end TopCat
