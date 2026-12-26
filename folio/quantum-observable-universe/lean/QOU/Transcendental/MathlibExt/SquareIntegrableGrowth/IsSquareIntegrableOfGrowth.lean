import QOU.Transcendental.MathlibExt.SquareIntegrableGrowth.MemLpOfInverse

/-!
# Forms of controlled growth on the cone are square-integrable, step 6 of 7: `isSquareIntegrable_of_growth`

The overview is in `QOU.Transcendental.MathlibExt.SquareIntegrableGrowth`.

Archimedean step: T3 `SquareIntegrableForms.isSquareIntegrable_of_growth`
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

/-- **A form of controlled growth is square-integrable**, if a power of the weight is. -/
theorem isSquareIntegrable_of_growth {S : Set Aˣ} (hS : ∀ g : Aˣ, ∃ b ∈ Λ, ∃ s ∈ S, g = b * s)
    {H : S → ℝ} (hH : ∀ g, 1 ≤ H g) {e : ℕ} {B : Aˣ ⧸ Λ → ℝ} (hB : MemLp B 2 ν)
    (hBH : ∀ s : S, H s ^ (e + 1) ≤ B (((s : Aˣ)⁻¹ : Aˣ) : Aˣ ⧸ Λ)) {η : smoothForms E (cone A) n}
    (hη : ∀ b ∈ Λ, ∀ (g : Aˣ) v, translate η.1 v (b * g) = translate η.1 v g)
    (h : Growth (fun g : S => (sandwich ((g : Aˣ) : A) (star ((g : Aˣ) : A)) : Herm A →L[ℝ] Herm A))
      (fun g => (action A).mapsTo g) 1 H e η) : IsSquareIntegrable Λ ν η where
  invariant := hη
  memLp v := by
    obtain ⟨C, hC, h₁⟩ := exists_norm_translate_le hH h v 0
    refine memLp_ofInverse (fun b hb g => hη b hb g v) ?_ hS hB (C := C) fun s hs => ?_
    · exact (contDiffOn_translate η v).continuousOn.comp_continuous Units.continuous_val
        fun g => g.isUnit
    · exact (h₁ ⟨s, hs⟩).1.trans (mul_le_mul_of_nonneg_left (hBH ⟨s, hs⟩) hC)
  memLp_fderiv v x := by
    obtain ⟨C, hC, h₁⟩ := exists_norm_translate_le hH h v x
    refine memLp_ofInverse (T := fun g => fderiv ℝ (translate η.1 v) g (g * x)) (fun b hb g => ?_)
      ?_ hS hB (C := C) fun s hs => ?_
    · change fderiv ℝ (translate η.1 v) ↑(b * g) (↑(b * g) * (x : A)) =
        fderiv ℝ (translate η.1 v) g (g * x)
      rw [fderiv_translate_pullUnit, fderiv_translate_pullUnit]
      refine congrArg (fun L : A →L[ℝ] E => L x) (Filter.EventuallyEq.fderiv_eq ?_)
      filter_upwards [(isOpen_isUnit A).mem_nhds isUnit_one] with c ⟨k, hk⟩
      rw [← hk, translate_pullUnit, translate_pullUnit, Units.val_mul, mul_assoc,
        ← Units.val_mul g k, hη b hb]
    · have h₂ := (contDiffOn_translate η v).continuousOn_fderiv_of_isOpen (isOpen_isUnit A)
        (by simp)
      exact (h₂.comp_continuous Units.continuous_val fun g => g.isUnit).clm_apply
        (Units.continuous_val.mul continuous_const)
    · exact (h₁ ⟨s, hs⟩).2.trans (mul_le_mul_of_nonneg_left (hBH ⟨s, hs⟩) hC)

end Integrability

end MathlibExt.SquareIntegrableForms
