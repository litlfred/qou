import QOU.Transcendental.MathlibExt.BasicMapNaturality.MapTrivialMap

/-!
# Restriction maps and the classes of basic forms, step 7 of 8: `trivialMap_basic_bijective`

The overview is in `QOU.Transcendental.MathlibExt.BasicMapNaturality`.

Archimedean step: T3 `HermitianSquares.trivialMap_basic_bijective`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace CategoryTheory SmoothForms SquareIntegrableForms

variable {Γ Γ' A : Type} [Group Γ] [Group Γ'] [NormedRing A] [NormedAlgebra ℝ A] [StarRing A]
  [StarModule ℝ A] [CStarRing A] [FiniteDimensional ℝ A] [CompleteSpace A]
  {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]
  (f : Γ →* Aˣ) (hf : ∀ R : ℝ, {γ : Γ | ‖(f γ : A)‖ ≤ R}.Finite)
  (f' : Γ' →* Aˣ) (hf' : ∀ R : ℝ, {γ : Γ' | ‖(f' γ : A)‖ ≤ R}.Finite)
  (hA : StarConvex ℝ 1 (squares A)) {α : Γ' →* Γ} {g : Aˣ}

/-- The classes of the basic forms, when the comparison theorem holds. -/
theorem trivialMap_basic_bijective {F : Type} [NormedAddCommGroup F] [InnerProductSpace ℝ F]
    [CompleteSpace F] {q : ℕ} (h : FormsComparison F f q) :
    Function.Bijective (trivialMap f hf hA (q + 1) ∘ₗ (basicInvariants A F q).subtype) :=
  (((groupCohomology.functor ℝ Γ (q + 1)).mapIso
    (coeffRepOneIso (F := F) f)).toLinearEquiv.bijective).comp (basicMap_bijective f hf hA h)

end MathlibExt.HermitianSquares
