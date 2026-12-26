import QOU.Transcendental.MathlibExt.RealizationAttach.HomotopyFunTotal

/-!
# RealizationAttach: `continuous_homotopyFun`

* `continuous_homotopyFun`

Archimedean step: T3 `continuous_homotopyFun`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

variable {F K : SSet.{u}} {n m l : ℕ}

namespace IsAttach

variable {f : F ⟶ K} {y : K _⦋m⦌} (h : IsAttach f y)

include h

theorem continuous_homotopyFun :
    Continuous fun p : I × punctured y => h.homotopyFun p.1 p.2 := by
  refine (h.isQuotientMap_total.restrictPreimage_isOpen
    (isOpen_punctured y)).continuous_lift_prod_right ?_
  exact h.continuous_preHomotopy.congr fun p => (h.homotopyFun_total p.1 p.2).symm

end IsAttach

end SSet
