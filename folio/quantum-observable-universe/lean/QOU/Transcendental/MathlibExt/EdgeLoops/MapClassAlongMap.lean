import QOU.MathlibExt.EdgeLoops.PathConnectedSpace

/-!
# EdgeLoops: `mapClass_along_map`

* `mapClass_along_map`

Archimedean step: T3 `mapClass_along_map`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

variable {K : SSet.{u}} {m n : ℕ} {Z : Type u} [TopologicalSpace Z]

variable (φ : C(toTop.obj K, Z))

theorem mapClass_along_map (θ : ⦋m⦌ ⟶ ⦋n⦌) (x : K _⦋n⦌) (a b : simplex.{u} m) :
    mapClass (along φ (K.map θ.op x)) a b =
      eqToHom (fg_congr (congrArg φ (pointOf_map θ x a))) ≫
        mapClass (along φ x) (push θ a) (push θ b) ≫
        eqToHom (fg_congr (congrArg φ (pointOf_map θ x b).symm)) :=
  mapClass_map (along φ x) (along φ (K.map θ.op x)) ⟨push θ, (SimplexCategory.toTop.map θ).hom.continuous⟩
    (fun z => congrArg φ (pointOf_map θ x z)) a b

end SSet
