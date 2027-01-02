import QOU.Transcendental.MathlibExt.Subdivision.ChainsMapGen

set_option backward.isDefEq.respectTransparency false

/-!
# Subdivision: `sdDeg_gen`

* `sdDeg`: barycentric subdivision in degree `n`.
* `sdDeg_gen`

Archimedean step: T3 `sdDeg_gen`
-/

open CategoryTheory Opposite Simplicial MonoidalCategory

universe u

namespace TopCat

variable {k : Type u} [Ring k] {X Y : TopCat.{u}} {m n l : ℕ}

variable (k) in
/-- Barycentric subdivision in degree `n`. -/
noncomputable def sdDeg (n : ℕ) :
    AcyclicModels.deg (chains.{u} k) n ⟶ AcyclicModels.deg (chains k) n :=
  (chainsFree k n).desc (((SSet.chains k).map (affine n)).f n
    (SSet.indiscrete.sd k (centre n) n (SSet.single (vertices n))))

theorem sdDeg_gen (n : ℕ) : (sdDeg k n).app _ (chainsFree k n).gen =
    ((SSet.chains k).map (affine n)).f n
      (SSet.indiscrete.sd k (centre n) n (SSet.single (vertices n))) :=
  AcyclicModels.FreeOn.desc_gen _ _

end TopCat
