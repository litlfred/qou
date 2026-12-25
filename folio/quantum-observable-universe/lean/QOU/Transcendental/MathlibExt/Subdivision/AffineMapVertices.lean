import QOU.Transcendental.MathlibExt.Subdivision.SdDegMap

/-!
# Subdivision: `affineMap_vertices`

* `affineMap_vertices`

Archimedean step: T3 `affineMap_vertices`
-/

open CategoryTheory Opposite Simplicial MonoidalCategory

universe u

namespace TopCat

variable {k : Type u} [Ring k] {X Y : TopCat.{u}} {m n l : ℕ}

theorem affineMap_vertices (n : ℕ) : affineMap (vertices.{u} n) = 𝟙 _ :=
  TopCat.hom_ext (ContinuousMap.ext comb_vertices)

end TopCat
