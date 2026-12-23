import QOU.Transcendental.MathlibExt.HarmonicRepresentative.IsRepSubSub

/-!
# The harmonic part of a closed square-integrable form, step 8 of 10: `tendsto_lintegral_of_isRep`

The overview is in `QOU.Transcendental.MathlibExt.HarmonicRepresentative`.

Archimedean step: T3 `SquareIntegrableForms.tendsto_lintegral_of_isRep`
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

omit [MeasurableSMul Aˣ (Aˣ ⧸ Λ)] [CompleteSpace E] in
/-- **Convergence in `L²` of the components implies convergence in the mean** on the compact subsets
of the cone. -/
theorem tendsto_lintegral_of_isRep [ν.IsOpenPosMeasure] [l.IsOpenPosMeasure]
    (b : Module.Basis β ℝ (Herm A)) {ζ : ℕ → smoothForms E (cone A) n}
    {R : ℕ → (Fin n → β) → Lp E 2 ν}
    (hR : ∀ i x, IsRep (R i x) fun a => translate (ζ i).1 (fun j => b (x j)) (Ring.inverse a))
    (h : ∀ x, Tendsto (fun i => ‖R i x‖ₑ) atTop (𝓝 0)) {m : Measure (Herm A)} [m.IsAddHaarMeasure]
    {C : Set (Herm A)} (hC : IsCompact C) (hCU : C ⊆ cone A) :
    Tendsto (fun i => ∫⁻ x in C, ‖(ζ i).1 x‖ₑ ∂m) atTop (𝓝 0) := by
  obtain ⟨M, hM⟩ := exists_lintegral_le_sum (E := E) (n := n) (l := l) (ν := ν) (m := m) b hC hCU
  have h₃ := ENNReal.Tendsto.const_mul (tendsto_finset_sum Finset.univ fun x _ => h x)
    (Or.inr (ENNReal.coe_ne_top (r := M)))
  rw [Finset.sum_const_zero, mul_zero] at h₃
  exact tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds h₃ (fun _ => zero_le _)
    fun i => hM _ _ (hR i)

end MathlibExt.SquareIntegrableForms
