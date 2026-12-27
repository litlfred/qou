import QOU.Transcendental.MathlibExt.TraceClass.TraceClassComp

/-!
# Cohomology classes of traces, step 6 of 10: `traceClass_eq_zero`

The overview is in `QOU.Transcendental.MathlibExt.TraceClass`.

Archimedean step: T3 `HermitianSquares.traceClass_eq_zero`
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

/-- A trace form is zero if its linear form is, when the forms embed in the cohomology. -/
theorem traceClass_eq_zero {p : ℕ} {τ : traces A} (h : traceClass f hf hA p τ = 0)
    (hi : ∀ β : (action A).isotropyInvariants (1 : Aˣ →* (ℝ →L[ℝ] ℝ)) p 1,
      β = traceInvariants p τ → trivialMap f hf hA p β = 0 → β = 0) (v : Fin p → Herm A) :
    τ.1 (standardForm ℝ A p fun i => (v i : A)) = 0 := by
  have h₁ := (KTheory.classForm ℚ ℝ ℝ Γ p).map_eq_zero_iff.1 h
  exact congrArg (fun β => β.1 v) (hi _ rfl h₁)

end Classes

end MathlibExt.HermitianSquares
