import QOU.Transcendental.MathlibExt.Subdivision.AffineMap2

set_option backward.isDefEq.respectTransparency false

/-!
# Subdivision: `sdDeg_affine_single`

* `sdDeg_affine_single`: subdivision of an affine simplex.

Archimedean step: T3 `sdDeg_affine_single`
-/

open CategoryTheory Opposite Simplicial MonoidalCategory

universe u

namespace TopCat

variable {k : Type u} [Ring k] {X Y : TopCat.{u}} {m n l : ℕ}

/-- Subdivision of an affine simplex. -/
theorem sdDeg_affine_single (v : Fin (m + 1) → simplex.{u} n) :
    (sdDeg k m).app _ (((SSet.chains k).map (affine n)).f m (SSet.single v)) =
      ((SSet.chains k).map (affine n)).f m
        (SSet.indiscrete.sd k (centre n) m (SSet.single v)) := by
  have h1 : ((SSet.chains k).map (affine n)).f m (SSet.single v) =
      ((chains k).map (affineMap v)).f m (chainsFree k m).gen :=
    (SSet.chains_map_single (affine n) v).trans (chains_map_gen (affineMap v)).symm
  rw [h1, sdDeg_map, sdDeg_gen, affine_map,
    SSet.indiscrete.sd_map (centre m) (centre n) (fun t => comb t v)
      fun l w => (comb_comb _ _ _).symm,
    SSet.chains_map_single]
  refine congrArg _ (congrArg _ (congrArg SSet.single ?_))
  exact funext fun j => comb_vertices_left j v

end TopCat
