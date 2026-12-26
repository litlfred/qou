import QOU.Transcendental.MathlibExt.SmoothRepresentatives.RepApply

/-!
# Alternating forms with square-integrable values that have smooth representatives, step 7 of 8: `neg_fderiv`

The overview is in `QOU.Transcendental.MathlibExt.SmoothRepresentatives`.

Archimedean step: T3 `SquareIntegrableForms.IsRep.neg_fderiv`
-/

namespace MathlibExt.SquareIntegrableForms

open Set MeasureTheory SmoothForms HermitianSquares SmoothVectors HomogeneousRepresentation
open scoped Topology ContDiff ENNReal

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [FiniteDimensional ℝ A] [CompleteSpace A]
  [MeasurableSpace A] [BorelSpace A] {Λ : Subgroup Aˣ} [MeasurableSpace (Aˣ ⧸ Λ)]
  [BorelSpace (Aˣ ⧸ Λ)] [MeasurableSMul Aˣ (Aˣ ⧸ Λ)] {ν : Measure (Aˣ ⧸ Λ)} [IsFiniteMeasure ν]
  [SMulInvariantMeasure Aˣ (Aˣ ⧸ Λ) ν] {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

namespace IsRep

variable {F F' : Lp E 2 ν} {U U' : A → E}

omit [FiniteDimensional ℝ A] [BorelSpace A] [BorelSpace (Aˣ ⧸ Λ)] [IsFiniteMeasure ν] in
/-- **The Lie algebra acts on representatives by derivatives.** -/
theorem neg_fderiv {F : smoothVectors (rep Aˣ E ν 2)} (h : IsRep F.1 U) (x : A) :
    IsRep (lieHom (rep Aˣ E ν 2) x F : Lp E 2 ν) (fun a => -fderiv ℝ U a (x * a)) where
  contDiffOn := (((h.contDiffOn.fderiv_of_isOpen (isOpen_isUnit A) (by simp)).clm_apply
    (contDiff_const.mul contDiff_id).contDiffOn)).neg
  mul_right a b hb := by
    have h₁ : HasFDerivAt U (fderiv ℝ U (a * b)) (a * b) :=
      ((h.contDiffOn.contDiffAt
          ((isOpen_isUnit A).mem_nhds (a.isUnit.mul b.isUnit))).differentiableAt
        (by simp)).hasFDerivAt
    have h₂ := h₁.comp (a : A) ((ContinuousLinearMap.mul ℝ A).flip (b : A)).hasFDerivAt
    have h₃ : HasFDerivAt U ((fderiv ℝ U (a * b)).comp ((ContinuousLinearMap.mul ℝ A).flip b))
        a := by
      refine h₂.congr_of_eventuallyEq ?_
      filter_upwards [(isOpen_isUnit A).mem_nhds a.isUnit] with c ⟨g, hg⟩
      rw [← hg]
      exact (h.mul_right g b hb).symm
    rw [h₃.fderiv]
    exact congrArg (fun z => -fderiv ℝ U (a * b) z) (mul_assoc _ _ _).symm
  ae_eq := by
    have h₀ (a : Aˣ) : a • ((1 : Aˣ) : Aˣ ⧸ Λ) = a := by
      rw [MulAction.Quotient.smul_coe, smul_eq_mul, mul_one]
    have h₁ := lieHom_rep_ae_eq (y₀ := ((1 : Aˣ) : Aˣ ⧸ Λ)) (U := U) (fun a =>
      (h.contDiffOn.contDiffAt ((isOpen_isUnit A).mem_nhds a.isUnit)).differentiableAt (by simp)) F
      (by simpa only [h₀] using h.ae_eq) x
    simpa only [h₀] using h₁

end IsRep

end MathlibExt.SquareIntegrableForms
