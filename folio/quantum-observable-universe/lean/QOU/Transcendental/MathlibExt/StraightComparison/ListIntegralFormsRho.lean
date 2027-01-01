import QOU.Transcendental.MathlibExt.StraightComparison.ListIntConst

/-!
# Integrals over straight simplices and invariant forms in group cohomology, step 10 of 12: `listIntegral_formsρ`

The overview is in `QOU.Transcendental.MathlibExt.StraightComparison`.

Archimedean step: T3 `MathlibExt.HermitianSquares.listIntegral_formsρ`
-/

set_option autoImplicit false

namespace MathlibExt.HermitianSquares

open OrderedClique SmoothForms StandardForm Set CategoryTheory groupHomology

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [CStarRing A] [FiniteDimensional ℝ A] [CompleteSpace A] {Γ : Type} [Group Γ]

/-- Moving the form by a group element moves the vertices by its inverse. -/
theorem listIntegral_formsρ (hA : Convex ℝ (squares A)) (f : Γ →* Aˣ) (g : Γ) (q : ℕ) (η : smoothForms ℝ (cone A) q)
    (l : List Γ) : listIntegral hA q (((action A).comap f).formsρ ((1 : Aˣ →* (ℝ →L[ℝ] ℝ)).comp f) q g η) (l.map (orbitPt f)) =
      listIntegral hA q η ((l.map (g⁻¹ • ·)).map (orbitPt f)) := by
  have e : ((action A).comap f).formsρ ((1 : Aˣ →* (ℝ →L[ℝ] ℝ)).comp f) q g η =
      pull (sandwich ((f g⁻¹ : Aˣ) : A) (star ((f g⁻¹ : Aˣ) : A))) ((action A).contDiffOn (f g⁻¹))
        ((action A).mapsTo (f g⁻¹)) η := by
    refine SmoothForms.ext fun x hx => ?_
    rw [SmoothAction.formsρ_apply _ _ _ _ hx]
    exact (pull_apply _ _ _ hx).symm
  rw [e]
  refine (listIntegral_pull hA hA (sandwich ((f g⁻¹ : Aˣ) : A) (star ((f g⁻¹ : Aˣ) : A)))
    ((action A).mapsTo (f g⁻¹)) q η _).trans ?_
  rw [List.map_map, List.map_map]
  exact congrArg _ (List.map_congr_left fun γ _ => (orbitPt_smul f g⁻¹ γ).symm)

end MathlibExt.HermitianSquares
