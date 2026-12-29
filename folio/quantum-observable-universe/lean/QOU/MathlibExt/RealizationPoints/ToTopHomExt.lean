import QOU.Transcendental.MathlibExt.RealizationPoints.DescTopPointOf

/-!
# RealizationPoints: `toTop_hom_ext`

* `toTop_hom_ext`: maps out of the realization agree if they agree on the simplices.
* `toTrivial`: any function, as a continuous map to a space with the trivial topology.
* `toTrivial_apply`
-/

open CategoryTheory Opposite Simplicial

universe u

namespace SSet

open TopCat

variable {K L : SSet.{u}} {n m : ℕ}

/-- Maps out of the realization agree if they agree on the simplices. -/
theorem toTop_hom_ext {Y : TopCat.{u}} {f g : toTop.obj K ⟶ Y}
    (h : ∀ n (x : K _⦋n⦌) t, f (pointOf x t) = g (pointOf x t)) : f = g := by
  apply (sSetTopAdj.homEquiv K Y).injective
  ext m x
  refine ULift.ext (ConcreteCategory.hom_ext _ _ fun t => ?_)
  rw [Adjunction.homEquiv_unit, Adjunction.homEquiv_unit]
  exact h m.unop.len x t

/-- Any function, as a continuous map to a space with the trivial topology. -/
def toTrivial {X : TopCat.{u}} {S : Type u} (f : X → S) : X ⟶ TopCat.trivial.obj S :=
  TopCat.adj₂.homEquiv X S (TypeCat.ofHom f)

theorem toTrivial_apply {X : TopCat.{u}} {S : Type u} (f : X → S) (x : X) : toTrivial f x = f x :=
  rfl

end SSet
