import QOU.Transcendental.MathlibExt.Subdivision.AffineMap

/-!
# Subdivision: `toSSet_map_toSing`

* `toSSet_map_toSing`
-/

open CategoryTheory Opposite Simplicial MonoidalCategory

universe u

namespace TopCat

variable {k : Type u} [Ring k] {X Y : TopCat.{u}} {m n l : ℕ}

theorem toSSet_map_toSing (f : simplex.{u} n ⟶ X) (g : X ⟶ Y) :
    (toSSet.map g).app _ (toSing f) = toSing (f ≫ g) := rfl

end TopCat
