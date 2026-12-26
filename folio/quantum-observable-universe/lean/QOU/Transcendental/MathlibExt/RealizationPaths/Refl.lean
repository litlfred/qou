import QOU.Transcendental.MathlibExt.PathGeneration
import QOU.Transcendental.MathlibExt.RealizationComparison

/-!
# RealizationPaths: `OnSimplices.refl`

* `OnSimplices`: a property of paths holds for the paths inside a simplex.
* `OnSimplices.refl`

Archimedean step: T3 `OnSimplices.refl`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

variable {K F : SSet.{u}} {m n : ℕ}

/-- A property of paths holds for the paths inside a simplex. -/
def OnSimplices (P : ∀ x y : toTop.obj K, Path x y → Prop) : Prop :=
  ∀ (n : ℕ) (x : K _⦋n⦌) (a b : simplex.{u} n) (δ : Path a b),
    P _ _ (δ.map (charMap x).hom.continuous)

theorem OnSimplices.refl {P : ∀ x y : toTop.obj K, Path x y → Prop} (h : OnSimplices P)
    (p : toTop.obj K) : P p p (Path.refl p) := by
  obtain ⟨n, x, t, rfl⟩ := exists_pointOf p
  exact PathClosed.congr (fun _ => rfl) (h n x t t (Path.refl t))

end SSet
