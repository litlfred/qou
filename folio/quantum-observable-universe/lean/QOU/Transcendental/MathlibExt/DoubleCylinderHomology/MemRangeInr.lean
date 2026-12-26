import QOU.Transcendental.MathlibExt.DoubleCylinderHomology.MemRangeIncl

/-!
# DoubleCylinderHomology: `mem_range_inr`

* `mem_range_inr`

Archimedean step: T3 `mem_range_inr`
-/

open CategoryTheory CategoryTheory.Limits Opposite Topology unitInterval

universe u

open ChainComplex

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

variable {f g} in
theorem mem_range_inr {p : doubleCylinder f g} (h : height f g p = 1) : p ∈ Set.range (inr f g) := by
  rcases exists_point f g p with ⟨⟨x, t⟩, rfl⟩ | ⟨y, rfl⟩ | ⟨v, rfl⟩
  · rw [height_cyl] at h
    obtain rfl : t = 1 := h
    exact ⟨g x, (cyl_one_apply f g x).symm⟩
  · rw [height_incl] at h; exact absurd h zero_ne_one
  · exact ⟨v, rfl⟩

end TopCat.doubleCylinder
