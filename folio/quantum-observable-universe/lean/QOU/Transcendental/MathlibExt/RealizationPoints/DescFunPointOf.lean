import QOU.MathlibExt.RealizationPoints.ToTopHomExt

/-!
# RealizationPoints: `descFun_pointOf`

* `descFun`: a function on the realization, from a compatible family of functions on the
  simplices.
* `descFun_pointOf`

Archimedean step: T3 `descFun_pointOf`
-/

open CategoryTheory Opposite Simplicial

universe u

namespace SSet

open TopCat

variable {K L : SSet.{u}} {n m : ℕ}

/-- A function on the realization, from a compatible family of functions on the simplices. -/
noncomputable def descFun {S : Type u} (g : ∀ n, K _⦋n⦌ → simplex.{u} n → S)
    (hg : ∀ m n (θ : ⦋m⦌ ⟶ ⦋n⦌) x t, g m (K.map θ.op x) t = g n x (SimplexCategory.toTop.map θ t)) :
    toTop.obj K → S :=
  descTop (Y := TopCat.trivial.obj S)
    { app := fun m => TypeCat.ofHom fun x => (⟨toTrivial (g m.unop.len x)⟩ :
        ULift (simplex.{u} m.unop.len ⟶ TopCat.trivial.obj S))
      naturality := fun m m' θ => by
        refine ConcreteCategory.hom_ext _ _ fun x => ?_
        exact ULift.ext (TopCat.hom_ext (ContinuousMap.ext fun t =>
          hg m'.unop.len m.unop.len θ.unop x t)) }

theorem descFun_pointOf {S : Type u} (g : ∀ n, K _⦋n⦌ → simplex.{u} n → S) (hg) (x : K _⦋n⦌)
    (t : simplex.{u} n) : descFun g hg (pointOf x t) = g n x t := descTop_pointOf _ x t

end SSet
