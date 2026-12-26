import QOU.Transcendental.MathlibExt.HarmonicRepresentative.ActEqSandwich

/-!
# The harmonic part of a closed square-integrable form, step 3 of 10: `translate_mul_of_isRep`

The overview is in `QOU.Transcendental.MathlibExt.HarmonicRepresentative`.

Archimedean step: T3 `SquareIntegrableForms.translate_mul_of_isRep`
-/

namespace MathlibExt.SquareIntegrableForms

open Set MeasureTheory Filter SmoothForms HermitianSquares SmoothVectors HomogeneousRepresentation
  LieCohomology EquivariantForms EquivariantDecomposition CasimirDecomposition StarDecomposition
  PositiveTrace
open scoped Topology ContDiff ENNReal NNReal InnerProductSpace

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [FiniteDimensional ℝ A] [CompleteSpace A]
  [MeasurableSpace A] [BorelSpace A] {Λ : Subgroup Aˣ} [MeasurableSpace (Aˣ ⧸ Λ)]
  [BorelSpace (Aˣ ⧸ Λ)] [MeasurableSMul Aˣ (Aˣ ⧸ Λ)] {ν : Measure (Aˣ ⧸ Λ)} [IsFiniteMeasure ν]
  [SMulInvariantMeasure Aˣ (Aˣ ⧸ Λ) ν] {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

variable [StarRing A] [StarModule ℝ A] [ContinuousStar A] {n : ℕ} [CompleteSpace E]
  {l : Measure Aˣ} [l.IsMulLeftInvariant] [l.IsMulRightInvariant] [IsFiniteMeasureOnCompacts l]
  {β : Type*} [Fintype β] {b : Module.Basis β ℝ (selfAdjoint.submodule ℝ A)}

omit [FiniteDimensional ℝ A] [MeasurableSpace A] [BorelSpace A] [BorelSpace (Aˣ ⧸ Λ)]
  [MeasurableSMul Aˣ (Aˣ ⧸ Λ)] [IsFiniteMeasure ν] [SMulInvariantMeasure Aˣ (Aˣ ⧸ Λ) ν]
  [CompleteSpace E] in
/-- A form whose components are representatives is invariant. -/
theorem translate_mul_of_isRep {φ : smoothForms E (cone A) n} {v : Fin n → Herm A} {F : Lp E 2 ν}
    (h : IsRep F fun a => translate φ.1 v (Ring.inverse a)) {c : Aˣ} (hc : c ∈ Λ) (g : Aˣ) :
    translate φ.1 v (c * g) = translate φ.1 v g := by
  have h := h.mul_right g⁻¹ c⁻¹ (inv_mem hc)
  rwa [← Units.val_mul, Ring.inverse_unit, Ring.inverse_unit, mul_inv_rev, inv_inv, inv_inv,
    Units.val_mul] at h

end MathlibExt.SquareIntegrableForms
