import QOU.Transcendental.MathlibExt.Subdivision.CombVerticesLeft

set_option backward.isDefEq.respectTransparency false

/-!
# Subdivision: `affine_map`

* `affine_map`: an affine map on affine simplices.

Archimedean step: T3 `affine_map`
-/

open CategoryTheory Opposite Simplicial MonoidalCategory

universe u

namespace TopCat

variable {k : Type u} [Ring k] {X Y : TopCat.{u}} {m n l : ℕ}

/-- An affine map on affine simplices. -/
theorem affine_map (v : Fin (m + 1) → simplex.{u} n) (z : ((SSet.chains k).obj _).X l) :
    ((chains k).map (affineMap v)).f l (((SSet.chains k).map (affine m)).f l z) =
      ((SSet.chains k).map (affine n)).f l
        (((SSet.chains k).map (SSet.indiscrete.map fun t => comb t v)).f l z) := by
  have h : affine m ≫ toSSet.map (affineMap v) =
      SSet.indiscrete.map (fun t => comb t v) ≫ affine n := by
    ext a w
    exact ULift.ext (TopCat.hom_ext (ContinuousMap.ext fun t => comb_comb _ _ _))
  have := ConcreteCategory.congr_hom (congrArg (fun a => ((SSet.chains k).map a).f l) h) z
  simp only [Functor.map_comp, HomologicalComplex.comp_f] at this
  exact this

end TopCat
