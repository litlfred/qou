import QOU.Transcendental.MathlibExt.BasicMapNaturality.ResCoeffRepOneIso

/-!
# Restriction maps and the classes of basic forms, step 4 of 8: `trivialMap_apply`

The overview is in `QOU.Transcendental.MathlibExt.BasicMapNaturality`.

Archimedean step: T3 `HermitianSquares.trivialMap_apply`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace CategoryTheory SmoothForms SquareIntegrableForms

variable {Γ Γ' A : Type} [Group Γ] [Group Γ'] [NormedRing A] [NormedAlgebra ℝ A] [StarRing A]
  [StarModule ℝ A] [CStarRing A] [FiniteDimensional ℝ A] [CompleteSpace A]
  {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]
  (f : Γ →* Aˣ) (hf : ∀ R : ℝ, {γ : Γ | ‖(f γ : A)‖ ≤ R}.Finite)
  (f' : Γ' →* Aˣ) (hf' : ∀ R : ℝ, {γ : Γ' | ‖(f' γ : A)‖ ≤ R}.Finite)
  (hA : StarConvex ℝ 1 (squares A)) {α : Γ' →* Γ} {g : Aˣ}

/-- The class of an alternating form fixed by the unitary group, in the cohomology of `Γ` with
trivial coefficients. -/
noncomputable def trivialMap (n : ℕ) :
    (action A).isotropyInvariants (1 : Aˣ →* (F →L[ℝ] F)) n 1 →ₗ[ℝ]
      groupCohomology (Rep.trivial ℝ Γ F) n :=
  ((groupCohomology.functor ℝ Γ n).mapIso
    (coeffRepOneIso (F := F) f)).toLinearEquiv.toLinearMap ∘ₗ unitaryInvariantsMap f hf hA n

theorem trivialMap_apply (n : ℕ)
    (β : (action A).isotropyInvariants (1 : Aˣ →* (F →L[ℝ] F)) n 1) :
    trivialMap f hf hA n β = (groupCohomology.map (MonoidHom.id Γ)
      (coeffRepOneIso (F := F) f).hom n).hom (unitaryInvariantsMap f hf hA n β) := rfl

end MathlibExt.HermitianSquares
