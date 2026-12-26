import QOU.Transcendental.MathlibExt.RealizationAttach.HomotopyFunZero

/-!
# RealizationAttach: `homotopyFun_map`

* `homotopyFun_map`

Archimedean step: T3 `homotopyFun_map`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

variable {F K : SSet.{u}} {n m l : ℕ}

namespace IsAttach

variable {f : F ⟶ K} {y : K _⦋m⦌} (h : IsAttach f y)

include h

theorem homotopyFun_map (s : I) (a : toTop.obj F) :
    h.homotopyFun s (h.toPunctured a) = toTop.map f a :=
  h.homotopyFun_total s ⟨Sum.inl a, h.map_mem_punctured a⟩

end IsAttach

end SSet
