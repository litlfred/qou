import QOU.Transcendental.MathlibExt.RealizationAttach.HomotopyFunMem

/-!
# RealizationAttach: `homotopyFun_zero`

* `homotopyFun_zero`

Archimedean step: T3 `homotopyFun_zero`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

variable {F K : SSet.{u}} {n m l : ℕ}

namespace IsAttach

variable {f : F ⟶ K} {y : K _⦋m⦌} (h : IsAttach f y)

include h

theorem homotopyFun_zero (p : punctured y) : h.homotopyFun 0 p = p := by
  obtain ⟨z, rfl⟩ := h.isQuotientMap_total.surjective.restrictPreimage (punctured y) p
  refine (h.homotopyFun_total 0 z).trans ?_
  obtain ⟨a | t, hz⟩ := z
  · rfl
  · exact congrArg (pointOf y) (radial_zero _)

end IsAttach

end SSet
