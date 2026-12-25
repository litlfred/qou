import QOU.Transcendental.MathlibExt.RealizationAttach.RadialNe

/-!
# RealizationAttach: `mem_range_iff`

* `mem_range_iff`

Archimedean step: T3 `mem_range_iff`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

variable {F K : SSet.{u}} {n m l : ℕ}

namespace IsAttach

variable {f : F ⟶ K} {y : K _⦋m⦌} (h : IsAttach f y)

include h

theorem mem_range_iff (t : simplex.{u} m) :
    pointOf y t ∈ Set.range (toTop.map f) ↔ ¬Interior t := by
  have := h.mono
  constructor
  · rintro ⟨p, hp⟩ ht
    obtain ⟨k, b, s, hb, hs, rfl⟩ := exists_normalForm p
    rw [toTop_map_pointOf] at hp
    have e := normalForm_unique ((nonDegenerate_iff_of_mono f _).mpr hb) hs h.nonDegenerate ht hp
    obtain rfl := congrArg Sigma.fst e
    exact h.disjoint b (congrArg Prod.fst (eq_of_heq (Sigma.mk.inj e).2))
  · intro ht
    obtain ⟨k, θ, r, _, hr, rfl⟩ := exists_face t
    obtain ⟨a, ha⟩ := h.boundary k θ fun hθ =>
      ht (hr.push θ (SimplexCategory.epi_iff_surjective.mp hθ))
    exact ⟨pointOf a r, by rw [toTop_map_pointOf, ha, pointOf_map]⟩

end IsAttach

end SSet
