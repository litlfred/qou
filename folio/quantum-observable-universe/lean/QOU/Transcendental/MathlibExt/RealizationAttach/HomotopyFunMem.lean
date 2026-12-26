import QOU.Transcendental.MathlibExt.RealizationAttach.ContinuousHomotopyFun

/-!
# RealizationAttach: `homotopyFun_mem`

* `homotopyFun_mem`

Archimedean step: T3 `homotopyFun_mem`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

variable {F K : SSet.{u}} {n m l : ℕ}

namespace IsAttach

variable {f : F ⟶ K} {y : K _⦋m⦌} (h : IsAttach f y)

include h

theorem homotopyFun_mem (s : I) (p : punctured y) : h.homotopyFun s p ∈ punctured y :=
  h.preHomotopy_mem s _

end IsAttach

end SSet
