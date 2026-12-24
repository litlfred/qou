import QOU.Transcendental.MathlibExt.RealizationAttach.EqOfInterior

/-!
# RealizationAttach: `exists_point`

* `exists_point`

Archimedean step: T3 `exists_point`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

variable {F K : SSet.{u}} {n m l : ℕ}

namespace IsAttach

variable {f : F ⟶ K} {y : K _⦋m⦌} (h : IsAttach f y)

include h

theorem exists_point (p : toTop.obj K) :
    p ∈ Set.range (toTop.map f) ∨ ∃ t, Interior t ∧ pointOf y t = p := by
  obtain ⟨n, x, t, rfl⟩ := exists_pointOf p
  rcases h.cover n x with ⟨a, rfl⟩ | ⟨τ, _, rfl⟩
  · exact Or.inl ⟨pointOf a t, toTop_map_pointOf f a t⟩
  · rw [pointOf_map]
    by_cases ht : Interior (push τ t)
    · exact Or.inr ⟨_, ht, rfl⟩
    · exact Or.inl ((h.mem_range_iff _).mpr ht)

end IsAttach

end SSet
