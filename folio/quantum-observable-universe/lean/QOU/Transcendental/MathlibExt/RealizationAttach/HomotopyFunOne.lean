import QOU.Transcendental.MathlibExt.RealizationAttach.HomotopyFunMap

/-!
# RealizationAttach: `homotopyFun_one`

* `homotopyFun_one`

Archimedean step: T3 `homotopyFun_one`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

variable {F K : SSet.{u}} {n m l : ℕ}

namespace IsAttach

variable {f : F ⟶ K} {y : K _⦋m⦌} (h : IsAttach f y)

include h

theorem homotopyFun_one (p : punctured y) : h.homotopyFun 1 p ∈ Set.range (toTop.map f) := by
  obtain ⟨z, rfl⟩ := h.isQuotientMap_total.surjective.restrictPreimage (punctured y) p
  refine (h.homotopyFun_total 1 z).symm ▸ ?_
  obtain ⟨a | t, hz⟩ := z
  · exact ⟨a, rfl⟩
  · exact (h.mem_range_iff _).mpr (not_interior_radial_one _)

end IsAttach

end SSet
