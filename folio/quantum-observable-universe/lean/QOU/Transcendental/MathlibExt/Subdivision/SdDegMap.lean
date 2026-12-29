import QOU.Transcendental.MathlibExt.Subdivision.SdDegGen

set_option backward.isDefEq.respectTransparency false

/-!
# Subdivision: `sdDeg_map`

* `sdDeg_map`

Archimedean step: T3 `sdDeg_map`
-/

open CategoryTheory Opposite Simplicial MonoidalCategory

universe u

namespace TopCat

variable {k : Type u} [Ring k] {X Y : TopCat.{u}} {m n l : ℕ}

theorem sdDeg_map (f : X ⟶ Y) (z : ((chains k).obj X).X n) :
    (sdDeg k n).app Y (((chains k).map f).f n z) =
      ((chains k).map f).f n ((sdDeg k n).app X z) :=
  ConcreteCategory.congr_hom ((sdDeg k n).naturality f) z

end TopCat
