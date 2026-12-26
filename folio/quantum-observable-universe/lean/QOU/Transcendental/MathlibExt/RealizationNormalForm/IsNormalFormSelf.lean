import QOU.Transcendental.MathlibExt.RealizationNormalForm.PointOfEq

/-!
# RealizationNormalForm: `isNormalForm_self`

* `isNormalForm_self`: a nondegenerate simplex and an interior point are their own normal form.

Archimedean step: T3 `isNormalForm_self`
-/

open CategoryTheory Opposite Simplicial

universe u

namespace SSet

open TopCat

variable {K L : SSet.{u}} {n m l : ℕ}

/-- A nondegenerate simplex and an interior point are their own normal form. -/
theorem isNormalForm_self {y : K _⦋m⦌} (hy : y ∈ K.nonDegenerate m) {s : simplex.{u} m}
    (hs : Interior s) : IsNormalForm y s y s :=
  ⟨hy, m, 𝟙 _, s, 𝟙 _, fun _ _ h => h, hs,
    ConcreteCategory.congr_hom (SimplexCategory.toTop.map_id _) s, inferInstance, rfl,
    ConcreteCategory.congr_hom (SimplexCategory.toTop.map_id _) s⟩

end SSet
