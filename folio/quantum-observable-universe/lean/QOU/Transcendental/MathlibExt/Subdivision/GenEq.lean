import QOU.Transcendental.MathlibExt.Subdivision.SdDegAffine

set_option backward.isDefEq.respectTransparency false

/-!
# Subdivision: `gen_eq`

* `gen_eq`

Archimedean step: T3 `gen_eq`
-/

open CategoryTheory Opposite Simplicial MonoidalCategory

universe u

namespace TopCat

variable {k : Type u} [Ring k] {X Y : TopCat.{u}} {m n l : ℕ}

theorem gen_eq (n : ℕ) : (chainsFree.{u} k n).gen =
    ((SSet.chains k).map (affine n)).f n (SSet.single (vertices n)) := by
  refine Eq.trans ?_ (SSet.chains_map_single (affine n) _).symm
  exact congrArg (SSet.single (K := toSSet.obj _)) (congrArg toSing (affineMap_vertices n).symm)

end TopCat
