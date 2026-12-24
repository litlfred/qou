import QOU.Transcendental.MathlibExt.SiegelIntegral.ExistsWeightLeBound

/-!
# The integral of the weight over a Siegel set, step 5 of 6: `lintegral_weight_lt_top`

The overview is in `QOU.Transcendental.MathlibExt.SiegelIntegral`.

Archimedean step: T3 `GeneralLinear.lintegral_weight_lt_top`
-/

namespace MathlibExt.GeneralLinear

open Set MeasureTheory Measure HermitianSquares UnitModulus SquareIntegrableForms GramCoordinates
  FrameIntegral TorusIntegral Module EquivariantDecomposition
open scoped ENNReal

variable {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)] {n : ℕ}

/-- **The integral of the weight over a Siegel set.** -/
theorem lintegral_weight_lt_top [Nonempty ι] [MeasurableSpace (RealPoints 𝕜 (Fin (n + 1)))]
    [BorelSpace (RealPoints 𝕜 (Fin (n + 1)))] (μ : Measure (RealPoints 𝕜 (Fin (n + 1))))
    [μ.IsAddHaarMeasure] {m : ℕ} (hm : m < n * ∑ i, finrank ℝ (𝕜 i)) (c b : ℝ) :
    ∫⁻ g in {g | IsSiegel (place 𝕜 (n + 1)) c (pt g : RealPoints 𝕜 (Fin (n + 1))) ∧
      modulus ℝ g ∈ Icc b⁻¹ b}, ENNReal.ofReal (weight g ^ m) ∂(HaarUnits.haar μ) < ⊤ := by
  obtain ⟨i₀⟩ := ‹Nonempty ι›
  obtain ⟨c', ρ, C, hc', hρ, hC, h⟩ := exists_weight_le_bound 𝕜 n m c b i₀
  have hS : MeasurableSet {g : (RealPoints 𝕜 (Fin (n + 1)))ˣ |
      IsSiegel (place 𝕜 (n + 1)) c (pt g : RealPoints 𝕜 (Fin (n + 1))) ∧
        modulus ℝ g ∈ Icc b⁻¹ b} :=
    (isClosed_isSiegel (norm_place_le (𝕜 := 𝕜)) (place_star (𝕜 := 𝕜)) c).measurableSet.inter
      (HaarUnits.continuous_modulus.measurable measurableSet_Icc)
  refine (HaarUnits.setLIntegral_le (μ := μ) (abs_det_mulRight (𝕜 := 𝕜) (κ := Fin (n + 1))) hS
    (fun g hg => hg.2.2) fun g hg => h g hg.1 hg.2).trans_lt
      (ENNReal.mul_lt_top ENNReal.ofReal_lt_top (lintegral_columnsMap_lt_top μ ?_))
  have : Nonempty ι := ⟨i₀⟩
  simp only [bound]
  rw [lintegral_indicator (.univ_pi fun i => measurableSet_boundedFrames _)]
  exact lintegral_frames_lt_top 𝕜 hm hc' hρ i₀ C

end MathlibExt.GeneralLinear
