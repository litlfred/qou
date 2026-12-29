import QOU.Transcendental.MathlibExt.Subdivision.GenEq

set_option backward.isDefEq.respectTransparency false

/-!
# Subdivision: `sdDeg_bd`

* `sdDeg_bd`: barycentric subdivision commutes with the boundary.

Archimedean step: T3 `sdDeg_bd`
-/

open CategoryTheory Opposite Simplicial MonoidalCategory

universe u

namespace TopCat

variable {k : Type u} [Ring k] {X Y : TopCat.{u}} {m n l : ℕ}

/-- Barycentric subdivision commutes with the boundary. -/
theorem sdDeg_bd (n : ℕ) : sdDeg.{u} k (n + 1) ≫ AcyclicModels.bd _ (n + 1) n =
    AcyclicModels.bd _ (n + 1) n ≫ sdDeg k n := by
  refine (chainsFree k (n + 1)).hom_ext ?_
  change ((chains k).obj _).d (n + 1) n ((sdDeg k (n + 1)).app _ (chainsFree k (n + 1)).gen) =
    (sdDeg k n).app _ (((chains k).obj _).d (n + 1) n (chainsFree k (n + 1)).gen)
  have c (z) : ((chains k).obj _).d (n + 1) n (((SSet.chains k).map (affine.{u} (n + 1))).f _ z) =
      ((SSet.chains k).map (affine (n + 1))).f n (((SSet.chains k).obj _).d (n + 1) n z) :=
    ConcreteCategory.congr_hom (((SSet.chains k).map (affine (n + 1))).comm (n + 1) n) z
  rw [sdDeg_gen, gen_eq, c, c, sdDeg_affine, SSet.indiscrete.d_sd]

end TopCat
