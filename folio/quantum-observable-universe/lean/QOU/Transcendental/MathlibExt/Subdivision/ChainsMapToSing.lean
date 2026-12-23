import QOU.MathlibExt.Subdivision.ToSSetMapToSing

/-!
# Subdivision: `chains_map_toSing`

* `chains_map_toSing`

Archimedean step: T3 `chains_map_toSing`
-/

open CategoryTheory Opposite Simplicial MonoidalCategory

universe u

namespace TopCat

variable {k : Type u} [Ring k] {X Y : TopCat.{u}} {m n l : ℕ}

theorem chains_map_toSing (f : simplex.{u} n ⟶ X) (g : X ⟶ Y) :
    ((chains k).map g).f n (SSet.single (K := toSSet.obj X) (toSing f)) =
      SSet.single (K := toSSet.obj Y) (toSing (f ≫ g)) :=
  SSet.chains_map_single (toSSet.map g) _

end TopCat
