import MathlibExt.ClassForm
import MathlibExt.StandardForm
import QOU.Transcendental.MathlibExt.StarHomNaturality

/-!
# Cohomology classes of traces, step 1 of 10: `hermTraceForm_apply`

The overview is in `QOU.Transcendental.MathlibExt.TraceClass`.

Archimedean step: T3 `HermitianSquares.hermTraceForm_apply`
-/

namespace MathlibExt.HermitianSquares

open StandardForm SmoothForms

attribute [local instance] Module.injective_of_isSemisimpleRing

section Forms

variable (A : Type) [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [CStarRing A] [FiniteDimensional ℝ A] [CompleteSpace A]

/-- The linear forms `τ` with `τ (a b) = τ (b a)`. -/
def traces : Submodule ℝ (A →ₗ[ℝ] ℝ) where
  carrier := {τ | ∀ a b, τ (a * b) = τ (b * a)}
  zero_mem' _ _ := rfl
  add_mem' h h' a b := congrArg₂ (· + ·) (h a b) (h' a b)
  smul_mem' c _ h a b := congrArg (c • ·) (h a b)

variable {A}

/-- The trace form on the self-adjoint elements. -/
noncomputable def hermTraceForm (p : ℕ) (τ : A →ₗ[ℝ] ℝ) : Herm A [⋀^Fin p]→L[ℝ] ℝ :=
  { (traceForm ℝ p τ).compLinearMap (selfAdjoint.submodule ℝ A).subtype with
    cont := by
      change Continuous fun v : Fin p → Herm A => τ (standardForm ℝ A p fun i => (v i : A))
      refine τ.continuous_of_finiteDimensional.comp ?_
      simp only [standardForm_apply, Units.smul_def]
      refine continuous_finset_sum _ fun σ _ => Continuous.zsmul ?_ _
      have h : ∀ {n : ℕ} (g : Fin n → Fin p),
          Continuous fun v : Fin p → Herm A => (List.ofFn fun i => (v (g i) : A)).prod := by
        intro n
        induction n with
        | zero => exact fun g => by simpa using continuous_const
        | succ n ih =>
          intro g
          simp only [List.ofFn_succ, List.prod_cons]
          exact (continuous_subtype_val.comp (continuous_apply _)).mul (ih _)
      exact h σ }

omit [CStarRing A] [CompleteSpace A] in
theorem hermTraceForm_apply (p : ℕ) (τ : A →ₗ[ℝ] ℝ) (v : Fin p → Herm A) :
    hermTraceForm p τ v = τ (standardForm ℝ A p fun i => (v i : A)) := rfl

end Forms

end MathlibExt.HermitianSquares
