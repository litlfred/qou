import QOU.MathlibExt.DoubleCylinderCovering.MapInrApply

/-!
# DoubleCylinderCovering: `exists_point'`

* `exists_point'`: every point lies in the interior of the cylinder or in one of the ends.

Archimedean step: T3 `exists_point'`
-/

open CategoryTheory CategoryTheory.Limits Topology unitInterval

universe u v

namespace TopCat.doubleCylinder

variable {X Y V X' Y' V' : TopCat.{u}} {f : X ⟶ Y} {g : X ⟶ V} {f' : X' ⟶ Y'} {g' : X' ⟶ V'}

/-- Every point lies in the interior of the cylinder or in one of the ends. -/
theorem exists_point' (p : doubleCylinder f g) :
    (∃ (x : X) (t : I), t ≠ 0 ∧ t ≠ 1 ∧ cyl f g (x, t) = p) ∨ (∃ y, incl f g y = p) ∨
      ∃ v, inr f g v = p := by
  rcases exists_point f g p with ⟨⟨x, t⟩, rfl⟩ | h | h
  · by_cases h₀ : t = 0
    · subst h₀; exact Or.inr (Or.inl ⟨_, (cyl_zero_apply f g x).symm⟩)
    by_cases h₁ : t = 1
    · subst h₁; exact Or.inr (Or.inr ⟨_, (cyl_one_apply f g x).symm⟩)
    exact Or.inl ⟨x, t, h₀, h₁, rfl⟩
  · exact Or.inr (Or.inl h)
  · exact Or.inr (Or.inr h)

end TopCat.doubleCylinder
