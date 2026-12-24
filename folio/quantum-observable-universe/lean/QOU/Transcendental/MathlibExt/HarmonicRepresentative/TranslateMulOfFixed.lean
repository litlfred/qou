import QOU.Transcendental.MathlibExt.HarmonicRepresentative.TranslateMulOfIsRep

/-!
# The harmonic part of a closed square-integrable form, step 4 of 10: `translate_mul_of_fixed`

The overview is in `QOU.Transcendental.MathlibExt.HarmonicRepresentative`.

Archimedean step: T3 `SquareIntegrableForms.translate_mul_of_fixed`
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

omit [FiniteDimensional ℝ A] [BorelSpace A] [BorelSpace (Aˣ ⧸ Λ)] [IsFiniteMeasure ν]
  [CompleteSpace E] in
/-- A form whose components are representatives of vectors that are fixed by a normal subgroup is
invariant under this subgroup. -/
theorem translate_mul_of_fixed [ν.IsOpenPosMeasure] {φ : smoothForms E (cone A) n}
    {v : Fin n → Herm A} {F : Lp E 2 ν} (h : IsRep F fun a => translate φ.1 v (Ring.inverse a))
    {G : Subgroup Aˣ} [G.Normal] (hF : ∀ g ∈ G, rep Aˣ E ν 2 g F = F) {g : Aˣ} (hg : g ∈ G)
        (k : Aˣ) :
    translate φ.1 v (g * k) = translate φ.1 v k := by
  have h₁ := h.rep_apply (k⁻¹ * g * k)
  have h₀ : k⁻¹ * g * k ∈ G := by
    simpa only [inv_inv] using Subgroup.Normal.conj_mem inferInstance g hg k⁻¹
  rw [hF _ h₀] at h₁
  have h₂ := h₁.eq h k⁻¹
  rw [← Units.val_mul, Ring.inverse_unit, Ring.inverse_unit, mul_inv_rev, inv_inv, inv_inv,
    mul_assoc, mul_inv_cancel_left, Units.val_mul] at h₂
  exact h₂

end MathlibExt.SquareIntegrableForms
