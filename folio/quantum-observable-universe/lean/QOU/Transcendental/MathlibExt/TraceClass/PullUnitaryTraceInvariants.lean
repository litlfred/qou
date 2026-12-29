import QOU.Transcendental.MathlibExt.TraceClass.HermTraceFormMem

/-!
# Cohomology classes of traces, step 3 of 10: `pullUnitary_traceInvariants`

The overview is in `QOU.Transcendental.MathlibExt.TraceClass`.

Archimedean step: T3 `HermitianSquares.pullUnitary_traceInvariants`
-/

namespace MathlibExt.HermitianSquares

open StandardForm SmoothForms

attribute [local instance] Module.injective_of_isSemisimpleRing

section Forms

variable (A : Type) [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [CStarRing A] [FiniteDimensional ℝ A] [CompleteSpace A]

variable {A}

/-- The trace forms, as forms fixed by the unitary group. -/
noncomputable def traceInvariants (p : ℕ) :
    traces A →ₗ[ℝ] (action A).isotropyInvariants (1 : Aˣ →* (ℝ →L[ℝ] ℝ)) p 1 where
  toFun τ := ⟨hermTraceForm p τ.1, hermTraceForm_mem p τ⟩
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

variable {A' : Type} [NormedRing A'] [NormedAlgebra ℝ A'] [StarRing A'] [StarModule ℝ A']
  [CStarRing A'] [FiniteDimensional ℝ A'] [CompleteSpace A']

/-- The composition with a homomorphism. -/
noncomputable def traces.comp (θ : A' →⋆ₐ[ℝ] A) : traces A →ₗ[ℝ] traces A' where
  toFun τ := ⟨τ.1 ∘ₗ (θ : A' →ₐ[ℝ] A).toLinearMap, fun a b => by
    change τ.1 (θ (a * b)) = τ.1 (θ (b * a))
    rw [map_mul θ, map_mul θ, τ.2]⟩
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

theorem pullUnitary_traceInvariants (θ : A' →⋆ₐ[ℝ] A) (p : ℕ) (τ : traces A) :
    pullUnitary θ p (traceInvariants p τ) = traceInvariants p (traces.comp θ τ) :=
  Subtype.ext (ContinuousAlternatingMap.ext fun v =>
    (congrArg τ.1 (map_standardForm ℝ (θ : A' →ₐ[ℝ] A) fun i => (v i : A'))).symm)

end Forms

end MathlibExt.HermitianSquares
