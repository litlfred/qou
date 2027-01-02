import QOU.Transcendental.MathlibExt.SquareIntegrableClass.CoeFnSumSmulToLp

/-!
# The class of a square-integrable form on the cone, and integration by parts, step 6 of 11: `isRep_formD`

The overview is in `QOU.Transcendental.MathlibExt.SquareIntegrableClass`.

Archimedean step: T3 `SquareIntegrableForms.isRep_formD`
-/

namespace MathlibExt.SquareIntegrableForms

open Set MeasureTheory SmoothForms ManifoldForms HermitianSquares SmoothVectors
    HomogeneousRepresentation
  LieCohomology
open scoped Topology ContDiff ENNReal InnerProductSpace

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [FiniteDimensional ℝ A] [CompleteSpace A]
  [MeasurableSpace A] [BorelSpace A] {Λ : Subgroup Aˣ} [MeasurableSpace (Aˣ ⧸ Λ)]
  [BorelSpace (Aˣ ⧸ Λ)] [MeasurableSMul Aˣ (Aˣ ⧸ Λ)] {ν : Measure (Aˣ ⧸ Λ)} [IsFiniteMeasure ν]
  [SMulInvariantMeasure Aˣ (Aˣ ⧸ Λ) ν] {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [StarRing A] [StarModule ℝ A] [ContinuousStar A] {n : ℕ}

omit [FiniteDimensional ℝ A] [BorelSpace A] [BorelSpace (Aˣ ⧸ Λ)] [IsFiniteMeasure ν] in
/-- **The derivative of a form with smooth representatives.** -/
theorem isRep_formD {φ : smoothForms E (cone A) n}
    {θ : Herm A [⋀^Fin n]→ₗ[ℝ] smoothVectors (rep Aˣ E ν 2)}
    (h : ∀ v, IsRep (θ v : Lp E 2 ν) (fun a => translate φ.1 v (Ring.inverse a)))
    (v : Fin (n + 1) → Herm A) :
    IsRep (((2⁻¹ : ℝ) • formD θ v : smoothVectors (rep Aˣ E ν 2)) : Lp E 2 ν)
      (fun a => translate (d φ).1 v (Ring.inverse a)) := by
  have h₁ := (IsRep.sum Finset.univ fun i : Fin (n + 1) =>
    ((h (i.removeNth v)).neg_fderiv (v i : A)).smul ((-1 : ℝ) ^ (i : ℕ))).smul 2⁻¹
  have h₂ : (((2⁻¹ : ℝ) • formD θ v : smoothVectors (rep Aˣ E ν 2)) : Lp E 2 ν) =
      (2⁻¹ : ℝ) • ∑ i : Fin (n + 1), (-1 : ℝ) ^ (i : ℕ) •
        (lieHom (rep Aˣ E ν 2) (v i : A) (θ (i.removeNth v)) : Lp E 2 ν) := by
    rw [formD_apply, Submodule.coe_smul, AddSubmonoidClass.coe_finset_sum]
    refine congrArg _ (Finset.sum_congr rfl fun i _ => ?_)
    rw [← Int.cast_smul_eq_zsmul ℝ, Int.cast_pow, Int.cast_neg, Int.cast_one]
    rfl
  rw [h₂]
  refine h₁.congr fun a => ?_
  rw [Ring.inverse_unit, translate_d]
  refine congrArg _ (Finset.sum_congr rfl fun i _ => ?_)
  rw [hasFDerivAt_translate_inverse, ← Int.cast_smul_eq_zsmul ℝ, Int.cast_pow, Int.cast_neg,
    Int.cast_one]

end MathlibExt.SquareIntegrableForms
