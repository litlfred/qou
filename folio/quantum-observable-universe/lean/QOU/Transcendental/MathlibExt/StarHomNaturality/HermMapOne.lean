import QOU.Transcendental.MathlibExt.StarHomNaturality.HomologyMapInvariantClass

/-!
# Naturality of the classes of invariant forms for homomorphisms of algebras, step 7 of 9: `hermMap_one`

The overview is in `QOU.Transcendental.MathlibExt.StarHomNaturality`.

Archimedean step: T3 `HermitianSquares.hermMap_one`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace CategoryTheory SmoothForms
open scoped ContDiff

variable {A A' : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [CStarRing A] [FiniteDimensional ℝ A] [CompleteSpace A] [NormedRing A'] [NormedAlgebra ℝ A']
  [StarRing A'] [StarModule ℝ A'] [CStarRing A'] [FiniteDimensional ℝ A'] [CompleteSpace A']
  (θ : A' →⋆ₐ[ℝ] A)

/-- A homomorphism of algebras with involution, on the self-adjoint elements. -/
noncomputable def hermMap : Herm A' →L[ℝ] Herm A :=
  LinearMap.toContinuousLinearMap
    { toFun := fun a => ⟨θ a, by
        change star (θ a) = θ a
        rw [← map_star, show star (a : A') = a from a.2]⟩
      map_add' := fun a b => Subtype.ext (map_add θ _ _)
      map_smul' := fun c a => Subtype.ext (map_smul θ c _) }

omit [CStarRing A] [FiniteDimensional ℝ A] [CompleteSpace A] [CStarRing A'] [CompleteSpace A'] in
theorem hermMap_one : hermMap θ 1 = 1 := Subtype.ext (map_one θ)

end MathlibExt.HermitianSquares
