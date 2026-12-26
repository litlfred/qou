import QOU.Transcendental.MathlibExt.SquareIntegrableClass.FderivMul

/-!
# The class of a square-integrable form on the cone, and integration by parts, step 8 of 11: `isRep`

The overview is in `QOU.Transcendental.MathlibExt.SquareIntegrableClass`.

Archimedean step: T3 `SquareIntegrableForms.IsSquareIntegrable.isRep`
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

omit [FiniteDimensional ℝ A] [MeasurableSpace A] [BorelSpace A] [BorelSpace (Aˣ ⧸ Λ)]
  [MeasurableSMul Aˣ (Aˣ ⧸ Λ)] [IsFiniteMeasure ν] [SMulInvariantMeasure Aˣ (Aˣ ⧸ Λ) ν] in
theorem isRep (v : Fin n → Herm A) :
    IsRep ((h.memLp v).toLp) (fun a => translate η.1 v (Ring.inverse a)) where
  contDiffOn := (contDiffOn_translate η v).comp (fun x ⟨g, hg⟩ => by
      rw [← hg]
      exact (contDiffAt_ringInverse ℝ g).contDiffWithinAt) fun x ⟨g, hg⟩ => by
    rw [← hg, Ring.inverse_unit]
    exact g⁻¹.isUnit
  mul_right a b hb := by
    rw [← Units.val_mul, Ring.inverse_unit, Ring.inverse_unit, mul_inv_rev, Units.val_mul,
      h.invariant _ (inv_mem hb)]
  ae_eq := by
    filter_upwards [(h.memLp v).coeFn_toLp] with y hy a ha
    rw [hy, ← ha, ofInverse_coe fun b hb g => h.invariant b hb g v, Ring.inverse_unit]

end IsSquareIntegrable

end MathlibExt.SquareIntegrableForms
