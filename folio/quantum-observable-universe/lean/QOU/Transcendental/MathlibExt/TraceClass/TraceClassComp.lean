import QOU.Transcendental.MathlibExt.TraceClass.TraceClassApply

/-!
# Cohomology classes of traces, step 5 of 10: `traceClass_comp`

The overview is in `QOU.Transcendental.MathlibExt.TraceClass`.

Archimedean step: T3 `HermitianSquares.traceClass_comp`
-/

namespace MathlibExt.HermitianSquares

open StandardForm SmoothForms

attribute [local instance] Module.injective_of_isSemisimpleRing

section Classes

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [CStarRing A] [FiniteDimensional ℝ A] [CompleteSpace A]
  {A' : Type} [NormedRing A'] [NormedAlgebra ℝ A'] [StarRing A'] [StarModule ℝ A']
  [CStarRing A'] [FiniteDimensional ℝ A'] [CompleteSpace A']
  {Γ Γ' : Type} [Group Γ] [Group Γ']
  (f : Γ →* Aˣ) (hf : ∀ R : ℝ, {γ : Γ | ‖(f γ : A)‖ ≤ R}.Finite)
  (f' : Γ' →* A'ˣ) (hf' : ∀ R : ℝ, {γ : Γ' | ‖(f' γ : A')‖ ≤ R}.Finite)
  (hA : StarConvex ℝ 1 (squares A)) (hA' : StarConvex ℝ 1 (squares A'))

/-- **The linear forms are natural in the algebra.** -/
theorem traceClass_comp (θ : A' →⋆ₐ[ℝ] A) {α : Γ' →* Γ}
    (h : ∀ γ, f (α γ) = Units.map (θ : A' →* A) (f' γ)) (p : ℕ) (τ : traces A)
    (x : groupHomology (Rep.trivial ℚ Γ' ℚ) p) :
    traceClass f' hf' hA' p (traces.comp θ τ) x =
      traceClass f hf hA p τ (KTheory.homologyMap ℚ α p x) := by
  have e : groupCohomology.restrict ℝ α ℝ p (trivialMap f hf hA p (traceInvariants p τ)) =
      trivialMap f' hf' hA' p (traceInvariants p (traces.comp θ τ)) :=
    (map_trivialMap_starHom θ f hf f' hf' hA hA' h p _).trans
      (congrArg (trivialMap f' hf' hA' p) (pullUnitary_traceInvariants θ p τ))
  rw [traceClass_apply, traceClass_apply, ← e]
  exact KTheory.classForm_restrict ℚ ℝ ℝ α p _ x

end Classes

end MathlibExt.HermitianSquares
