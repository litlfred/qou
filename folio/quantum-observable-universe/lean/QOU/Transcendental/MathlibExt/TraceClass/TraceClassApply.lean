import QOU.Transcendental.MathlibExt.TraceClass.PullUnitaryTraceInvariants

/-!
# Cohomology classes of traces, step 4 of 10: `traceClass_apply`

The overview is in `QOU.Transcendental.MathlibExt.TraceClass`.

Archimedean step: T3 `HermitianSquares.traceClass_apply`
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

/-- The linear forms on the rational homology of a discrete group given by the trace forms. -/
noncomputable def traceClass (p : ℕ) :
    traces A →ₗ[ℝ] (groupHomology (Rep.trivial ℚ Γ ℚ) p →ₗ[ℚ] ℝ) :=
  (KTheory.classForm ℚ ℝ ℝ Γ p).toLinearMap ∘ₗ trivialMap f hf hA p ∘ₗ traceInvariants p

theorem traceClass_apply (p : ℕ) (τ : traces A) : traceClass f hf hA p τ =
    KTheory.classForm ℚ ℝ ℝ Γ p (trivialMap f hf hA p (traceInvariants p τ)) := rfl

end Classes

end MathlibExt.HermitianSquares
