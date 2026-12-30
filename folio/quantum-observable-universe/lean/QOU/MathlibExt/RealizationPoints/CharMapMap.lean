import QOU.Transcendental.MathlibExt.RealizationPoints.OfSing

/-!
# RealizationPoints: `charMap_map`

* `charMap_map`
* `pointOf_map`
* `toTop_map_pointOf`
* `descTop`: a map out of the realization, from a map to the singular simplicial set.
-/

open CategoryTheory Opposite Simplicial

universe u

namespace SSet

open TopCat

variable {K L : SSet.{u}} {n m : ℕ}

theorem charMap_map (θ : ⦋m⦌ ⟶ ⦋n⦌) (x : K _⦋n⦌) :
    charMap (K.map θ.op x) = SimplexCategory.toTop.map θ ≫ charMap x := by
  have h := ConcreteCategory.congr_hom ((sSetTopAdj.unit.app K).naturality θ.op) x
  exact congrArg ULift.down h

theorem pointOf_map (θ : ⦋m⦌ ⟶ ⦋n⦌) (x : K _⦋n⦌) (t : simplex.{u} m) :
    pointOf (K.map θ.op x) t = pointOf x (SimplexCategory.toTop.map θ t) :=
  ConcreteCategory.congr_hom (charMap_map θ x) t

theorem toTop_map_pointOf (f : K ⟶ L) (x : K _⦋n⦌) (t : simplex.{u} n) :
    toTop.map f (pointOf x t) = pointOf (f.app _ x) t := by
  have h := ConcreteCategory.congr_hom
    (congrArg (fun g => NatTrans.app g (op ⦋n⦌)) (sSetTopAdj.unit.naturality f)) x
  exact ConcreteCategory.congr_hom (congrArg ULift.down h).symm t

/-- A map out of the realization, from a map to the singular simplicial set. -/
noncomputable def descTop {Y : TopCat.{u}} (g : K ⟶ toSSet.obj Y) : toTop.obj K ⟶ Y :=
  (sSetTopAdj.homEquiv K Y).symm g

end SSet
