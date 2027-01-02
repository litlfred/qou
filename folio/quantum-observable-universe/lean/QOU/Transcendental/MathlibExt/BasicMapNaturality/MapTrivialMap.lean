import QOU.Transcendental.MathlibExt.BasicMapNaturality.MapUnitaryInvariantsMap

/-!
# Restriction maps and the classes of basic forms, step 6 of 8: `map_trivialMap`

The overview is in `QOU.Transcendental.MathlibExt.BasicMapNaturality`.

Archimedean step: T3 `HermitianSquares.map_trivialMap`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace CategoryTheory SmoothForms SquareIntegrableForms

variable {Γ Γ' A : Type} [Group Γ] [Group Γ'] [NormedRing A] [NormedAlgebra ℝ A] [StarRing A]
  [StarModule ℝ A] [CStarRing A] [FiniteDimensional ℝ A] [CompleteSpace A]
  {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]
  (f : Γ →* Aˣ) (hf : ∀ R : ℝ, {γ : Γ | ‖(f γ : A)‖ ≤ R}.Finite)
  (f' : Γ' →* Aˣ) (hf' : ∀ R : ℝ, {γ : Γ' | ‖(f' γ : A)‖ ≤ R}.Finite)
  (hA : StarConvex ℝ 1 (squares A)) {α : Γ' →* Γ} {g : Aˣ}

/-- **The classes of the invariant forms are natural in the group.** -/
theorem map_trivialMap (h : ∀ γ, g * f (α γ) = f' γ * g) (n : ℕ)
    (β : (action A).isotropyInvariants (1 : Aˣ →* (F →L[ℝ] F)) n 1) :
    groupCohomology.restrict ℝ α F n (trivialMap f hf hA n β) = trivialMap f' hf' hA n β := by
  let i := coeffRepOneIso (F := F) f
  let i' := coeffRepOneIso (F := F) f'
  have h₀ : (Rep.resFunctor α).map i.hom ≫ groupCohomology.trivialRes ℝ α F =
      SmoothAction.coeffMap (1 : Aˣ →* (F →L[ℝ] F)) h ≫ i'.hom :=
    res_coeffRepOneIso f f' h
  have h₁ := groupCohomology.map_square i.hom i'.hom _ _ h₀ n
  have h₂ := LinearMap.congr_fun (congrArg ModuleCat.Hom.hom h₁) (unitaryInvariantsMap f hf hA n β)
  rw [trivialMap_apply, trivialMap_apply, ← map_unitaryInvariantsMap f hf f' hf' hA h n β]
  exact h₂

end MathlibExt.HermitianSquares
