import QOU.Transcendental.MathlibExt.RealizationPaths.Refl

/-!
# RealizationPaths: `OnSimplices.comap`

* `OnSimplices.comap`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

variable {K F : SSet.{u}} {m n : ℕ}

theorem OnSimplices.comap {P : ∀ x y : toTop.obj K, Path x y → Prop} (h : OnSimplices P)
    (f : F ⟶ K) : OnSimplices fun x y (γ : Path x y) =>
      P _ _ (γ.map (toTop.map f).hom.continuous) := fun n x a b δ =>
  PathClosed.congr (fun t => (toTop_map_pointOf f x (δ t)).symm) (h n (f.app _ x) a b δ)

end SSet
