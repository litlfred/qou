import QOU.Transcendental.MathlibExt.DoubleCylinderHomology.SlideZero

/-!
# DoubleCylinderHomology: `mem_range_incl`

* `mem_range_incl`

Archimedean step: T3 `mem_range_incl`
-/

open CategoryTheory CategoryTheory.Limits Opposite Topology unitInterval

universe u

open ChainComplex

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

/-! ### The two open sets -/

variable {f g} in
theorem mem_range_incl {p : doubleCylinder f g} (h : height f g p = 0) : p ∈ Set.range (incl f g) := by
  rcases exists_point f g p with ⟨⟨x, t⟩, rfl⟩ | ⟨y, rfl⟩ | ⟨v, rfl⟩
  · rw [height_cyl] at h
    obtain rfl : t = 0 := h
    exact ⟨f x, (cyl_zero_apply f g x).symm⟩
  · exact ⟨y, rfl⟩
  · rw [height_inr] at h; exact absurd h one_ne_zero

end TopCat.doubleCylinder
