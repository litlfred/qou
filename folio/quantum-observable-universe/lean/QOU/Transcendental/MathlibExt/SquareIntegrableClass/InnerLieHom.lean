import QOU.Transcendental.MathlibExt.SquareIntegrableClass.ToFormComp

/-!
# The class of a square-integrable form on the cone, and integration by parts, step 10 of 11: `inner_lieHom`

The overview is in `QOU.Transcendental.MathlibExt.SquareIntegrableClass`.

Archimedean step: T3 `SquareIntegrableForms.IsSquareIntegrable.inner_lieHom`
-/

namespace MathlibExt.SquareIntegrableForms

open Set MeasureTheory SmoothForms ManifoldForms HermitianSquares SmoothVectors
    HomogeneousRepresentation
  LieCohomology
open scoped Topology ContDiff ENNReal InnerProductSpace

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [FiniteDimensional ℝ A] [CompleteSpace A]
  [MeasurableSpace A] [BorelSpace A] {Λ : Subgroup Aˣ} [MeasurableSpace (Aˣ ⧸ Λ)]
  [BorelSpace (Aˣ ⧸ Λ)] [MeasurableSMul Aˣ (Aˣ ⧸ Λ)] {ν : Measure (Aˣ ⧸ Λ)} [IsFiniteMeasure ν]
  [SMulInvariantMeasure Aˣ (Aˣ ⧸ Λ) ν] {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [StarRing A] [StarModule ℝ A] [ContinuousStar A] {n : ℕ}

namespace IsSquareIntegrable

variable {η : smoothForms E (cone A) n} (h : IsSquareIntegrable Λ ν η)
include h

/-- The class of the derivative of a component. -/
noncomputable def derivClass (v : Fin n → Herm A) (x : Herm A) : Lp E 2 ν :=
  (h.memLp_fderiv v x).toLp

/-- **Integration by parts.** -/
theorem inner_lieHom [CompleteSpace E] (v : Fin n → Herm A) (x : Herm A)
    (ψ : smoothVectors (rep Aˣ E ν 2)) :
    ⟪h.toForm v, (lieHom (rep Aˣ E ν 2) x ψ : Lp E 2 ν)⟫_ℝ =
      -⟪h.derivClass v x, (ψ : Lp E 2 ν)⟫_ℝ := by
  have hemb := Units.isOpenEmbedding_val (R := A)
  have : ProperSpace A := FiniteDimensional.proper_real A
  have : SecondCountableTopology Aˣ := hemb.isEmbedding.secondCountableTopology
  have := HomogeneousRegular.regularSpace_quotient Λ
  have h₀ (a : Aˣ) : a • ((1 : Aˣ) : Aˣ ⧸ Λ) = a := by
    rw [MulAction.Quotient.smul_coe, smul_eq_mul, mul_one]
  refine inner_lieHom_of_fderiv (y₀ := ((1 : Aˣ) : Aˣ ⧸ Λ))
    (U := fun a => translate η.1 v (Ring.inverse a))
    (Filter.Eventually.of_forall fun y => ?_) (fun a => ?_) (h.memLp v) (h.memLp_fderiv v x) x
    (fun a => ?_) (fun a => ?_) ψ
  · obtain ⟨a, ha⟩ := QuotientGroup.mk_surjective y
    exact ⟨a, (h₀ a).trans ha⟩
  · exact ((h.isRep v).contDiffOn.contDiffAt ((isOpen_isUnit A).mem_nhds a.isUnit)).differentiableAt
      (by simp)
  · rw [h₀, ofInverse_coe fun b hb g => h.invariant b hb g v]
    exact congrArg _ (Ring.inverse_unit a).symm
  · rw [h₀, ofInverse_coe fun b hb g => h.fderiv_mul v x b hb g, hasFDerivAt_translate_inverse]

end IsSquareIntegrable

end MathlibExt.SquareIntegrableForms
