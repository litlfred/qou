import QOU.Transcendental.MathlibExt.SquareIntegrableClass.IsRep

/-!
# The class of a square-integrable form on the cone, and integration by parts, step 9 of 11: `toForm_comp`

The overview is in `QOU.Transcendental.MathlibExt.SquareIntegrableClass`.

Archimedean step: T3 `SquareIntegrableForms.IsSquareIntegrable.toForm_comp`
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

/-- **The class of a square-integrable form.** -/
noncomputable def toForm : Herm A [⋀^Fin n]→ₗ[ℝ] Lp E 2 ν where
  toFun v := (h.memLp v).toLp
  map_update_add' v i x y := by
    rw [← MemLp.toLp_add]
    exact MemLp.toLp_congr _ _ (Filter.Eventually.of_forall fun z =>
      (translateMap η (Quotient.out z)⁻¹).map_update_add v i x y)
  map_update_smul' v i c x := by
    rw [← MemLp.toLp_const_smul]
    exact MemLp.toLp_congr _ _ (Filter.Eventually.of_forall fun z =>
      (translateMap η (Quotient.out z)⁻¹).map_update_smul v i c x)
  map_eq_zero_of_eq' v i j hv hij := by
    rw [← MemLp.toLp_zero (MemLp.zero : MemLp (0 : Aˣ ⧸ Λ → E) 2 ν)]
    exact MemLp.toLp_congr _ _ (Filter.Eventually.of_forall fun z =>
      (translateMap η (Quotient.out z)⁻¹).map_eq_zero_of_eq v hv hij)

omit [FiniteDimensional ℝ A] [BorelSpace A] [BorelSpace (Aˣ ⧸ Λ)] [IsFiniteMeasure ν] in
/-- The class is equivariant under the unitary group. -/
theorem toForm_comp (k : Aˣ) (hk : (k : A) * star (k : A) = 1) (v : Fin n → Herm A) :
    h.toForm (fun j => sandwich (k : A) (star (k : A)) (v j)) = rep Aˣ E ν 2 k (h.toForm v) := by
  refine Lp.ext ?_
  filter_upwards [(h.isRep _).ae_eq, ((h.isRep v).rep_apply k).ae_eq] with y h₁ h₂
  obtain ⟨a, ha⟩ := QuotientGroup.mk_surjective y
  refine (h₁ a ha).trans (Eq.trans ?_ (h₂ a ha).symm)
  rw [← Units.val_mul, Ring.inverse_unit, Ring.inverse_unit, mul_inv_rev, inv_inv, Units.val_mul,
    translate_mul_unitary _ _ _ hk]

end IsSquareIntegrable

end MathlibExt.SquareIntegrableForms
