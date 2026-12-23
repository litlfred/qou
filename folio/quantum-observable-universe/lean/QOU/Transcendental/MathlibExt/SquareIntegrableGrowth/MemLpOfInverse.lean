import QOU.Transcendental.MathlibExt.SquareIntegrableGrowth.ExistsNormTranslateLe

/-!
# Forms of controlled growth on the cone are square-integrable, step 5 of 7: `memLp_ofInverse`

The overview is in `QOU.Transcendental.MathlibExt.SquareIntegrableGrowth`.

Archimedean step: T3 `SquareIntegrableForms.memLp_ofInverse`
-/

namespace MathlibExt.SquareIntegrableForms

open Set MeasureTheory Filter SmoothForms HermitianSquares InvariantDerivative
  SmoothVectors ManifoldForms
open scoped Topology ContDiff ENNReal NNReal

section Integrability

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [FiniteDimensional ℝ A] [CompleteSpace A]
  [StarRing A] [StarModule ℝ A] [ContinuousStar A] {Λ : Subgroup Aˣ} [MeasurableSpace (Aˣ ⧸ Λ)]
  [BorelSpace (Aˣ ⧸ Λ)] {ν : Measure (Aˣ ⧸ Λ)} {E : Type} [NormedAddCommGroup E]
  [InnerProductSpace ℝ E] {n : ℕ}

omit [StarRing A] [StarModule ℝ A] [ContinuousStar A] [InnerProductSpace ℝ E] in
/-- A function on `Aˣ/Λ` that comes from a continuous function and is bounded on representatives. -/
theorem memLp_ofInverse {T : A → E} (hT : ∀ b ∈ Λ, ∀ g : Aˣ, T (b * g) = T g)
    (hTc : Continuous fun g : Aˣ => T g) {S : Set Aˣ} (hS : ∀ g : Aˣ, ∃ b ∈ Λ, ∃ s ∈ S, g = b * s)
    {B : Aˣ ⧸ Λ → ℝ} (hB : MemLp B 2 ν) {C : ℝ}
    (h : ∀ s ∈ S, ‖T (s : Aˣ)‖ ≤ C * B ((s⁻¹ : Aˣ) : Aˣ ⧸ Λ)) : MemLp (ofInverse Λ T) 2 ν := by
  have : ProperSpace A := FiniteDimensional.proper_real A
  have : SecondCountableTopology Aˣ :=
    (Units.isOpenEmbedding_val (R := A)).isEmbedding.secondCountableTopology
  have hc : Continuous (ofInverse Λ T) := by
    refine continuous_coinduced_dom.2 ?_
    refine (hTc.comp continuous_inv).congr fun a => ?_
    exact (ofInverse_coe hT a).symm
  refine (hB.const_mul C).mono hc.aestronglyMeasurable (Filter.Eventually.of_forall fun y => ?_)
  obtain ⟨b, hb, s, hs, hy⟩ := hS y.out⁻¹
  have h₁ : ((s⁻¹ : Aˣ) : Aˣ ⧸ Λ) = y := by
    refine Eq.trans ?_ (QuotientGroup.out_eq' y)
    refine QuotientGroup.eq.2 ?_
    rw [inv_inv, ← inv_inv y.out, hy, mul_inv_rev, mul_inv_cancel_left]
    exact inv_mem hb
  have h₂ : ofInverse Λ T y = T s := by
    change T ↑y.out⁻¹ = T s
    rw [hy, Units.val_mul, hT b hb]
  rw [h₂]
  exact ((h s hs).trans_eq (by rw [h₁])).trans (le_abs_self _)

end Integrability

end MathlibExt.SquareIntegrableForms
