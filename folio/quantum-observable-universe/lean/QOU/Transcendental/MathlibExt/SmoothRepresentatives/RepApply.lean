import QOU.Transcendental.MathlibExt.SmoothRepresentatives.Sum

/-!
# Alternating forms with square-integrable values that have smooth representatives, step 6 of 8: `rep_apply`

The overview is in `QOU.Transcendental.MathlibExt.SmoothRepresentatives`.

Archimedean step: T3 `SquareIntegrableForms.IsRep.rep_apply`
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

omit [FiniteDimensional ℝ A] [CompleteSpace A] [BorelSpace A] [BorelSpace (Aˣ ⧸ Λ)]
  [IsFiniteMeasure ν] in
/-- The representative of a translate. -/
theorem rep_apply (h : IsRep F U) (k : Aˣ) :
    IsRep (rep Aˣ E ν 2 k F) (fun a => U (↑k⁻¹ * a)) where
  contDiffOn := h.contDiffOn.comp (contDiff_const.mul contDiff_id).contDiffOn
    fun _ hx => k⁻¹.isUnit.mul hx
  mul_right a b hb := by
    have h₁ := h.mul_right (k⁻¹ * a) b hb
    rwa [Units.val_mul, mul_assoc] at h₁
  ae_eq := by
    have h₁ : ∀ᵐ y ∂ν, ∀ a : Aˣ, (a : Aˣ ⧸ Λ) = k⁻¹ • y → F (k⁻¹ • y) = U a :=
      (measurePreserving_smul k⁻¹ ν).quasiMeasurePreserving.ae h.ae_eq
    filter_upwards [h₁, DomMulAct.smul_Lp_ae_eq (DomMulAct.mk k⁻¹) F] with y h₂ h₃ a ha
    refine h₃.trans ((h₂ (k⁻¹ * a) ?_).trans (by rw [Units.val_mul]))
    rw [← ha]
    rfl

end IsRep

end MathlibExt.SquareIntegrableForms
