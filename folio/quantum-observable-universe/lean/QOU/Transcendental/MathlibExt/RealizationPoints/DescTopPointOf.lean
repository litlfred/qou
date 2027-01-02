import QOU.MathlibExt.RealizationPoints.CharMapMap

/-!
# RealizationPoints: `descTop_pointOf`

* `descTop_pointOf`

Archimedean step: T3 `descTop_pointOf`
-/

open CategoryTheory Opposite Simplicial

universe u

namespace SSet

open TopCat

variable {K L : SSet.{u}} {n m : ℕ}

theorem descTop_pointOf {Y : TopCat.{u}} (g : K ⟶ toSSet.obj Y) (x : K _⦋n⦌) (t : simplex.{u} n) :
    descTop g (pointOf x t) =
      ofSing (g.app (op ⦋n⦌) x) t := by
  have h : sSetTopAdj.unit.app K ≫ toSSet.map (descTop g) = g := by
    exact (sSetTopAdj.homEquiv_unit K Y _).symm.trans (Equiv.apply_symm_apply _ _)
  have := ConcreteCategory.congr_hom (congrArg (fun a => NatTrans.app a (op ⦋n⦌)) h) x
  exact ConcreteCategory.congr_hom (congrArg ULift.down this) t

end SSet
