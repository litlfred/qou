import QOU.Transcendental.MathlibExt.TraceClass.HermTraceFormApply

/-!
# Cohomology classes of traces, step 2 of 10: `hermTraceForm_mem`

The overview is in `QOU.Transcendental.MathlibExt.TraceClass`.

Archimedean step: T3 `HermitianSquares.hermTraceForm_mem`
-/

namespace MathlibExt.HermitianSquares

open StandardForm SmoothForms

attribute [local instance] Module.injective_of_isSemisimpleRing

section Forms

variable (A : Type) [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [CStarRing A] [FiniteDimensional ℝ A] [CompleteSpace A]

variable {A}

theorem hermTraceForm_mem (p : ℕ) (τ : traces A) : hermTraceForm p τ.1 ∈
    (action A).isotropyInvariants (1 : Aˣ →* (ℝ →L[ℝ] ℝ)) p 1 := by
  refine (isotropyInvariants_iff _).2 fun u hu v => ?_
  have hu' : star (u : A) = ((u⁻¹ : Aˣ) : A) := (Units.inv_eq_of_mul_eq_one_right hu).symm
  let c : A →ₐ[ℝ] A := MulSemiringAction.toAlgHom ℝ A (ConjAct.toConjAct u)
  have hc (a : A) : c a = u * a * star (u : A) := by
    rw [hu']
    exact ConjAct.units_smul_def _ _
  rw [hermTraceForm_apply, hermTraceForm_apply]
  have h₁ : (fun i => ((sandwich (u : A) (star (u : A)) (v i) : Herm A) : A)) =
      fun i => c (v i) := funext fun i => (coe_sandwich _ _).trans (hc _).symm
  rw [h₁, ← map_standardForm, hc, τ.2, ← mul_assoc, hu', Units.inv_mul, one_mul]

end Forms

end MathlibExt.HermitianSquares
