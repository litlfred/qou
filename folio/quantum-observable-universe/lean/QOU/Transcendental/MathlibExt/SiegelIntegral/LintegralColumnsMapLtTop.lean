import QOU.Transcendental.MathlibExt.SiegelIntegral.BijectiveColumnsMap

/-!
# The integral of the weight over a Siegel set, step 3 of 6: `lintegral_columnsMap_lt_top`

The overview is in `QOU.Transcendental.MathlibExt.SiegelIntegral`.

Archimedean step: T3 `GeneralLinear.lintegral_columnsMap_lt_top`
-/

namespace MathlibExt.GeneralLinear

open Set MeasureTheory Measure HermitianSquares UnitModulus SquareIntegrableForms GramCoordinates
  FrameIntegral TorusIntegral Module EquivariantDecomposition
open scoped ENNReal

variable {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)] {n : ℕ}

/-- Integrals over the algebra and over the frames. -/
theorem lintegral_columnsMap_lt_top [MeasurableSpace (RealPoints 𝕜 (Fin (n + 1)))]
    [BorelSpace (RealPoints 𝕜 (Fin (n + 1)))] (μ : Measure (RealPoints 𝕜 (Fin (n + 1))))
    [μ.IsAddHaarMeasure] {Φ : (∀ i, Fin (n + 1) → EuclideanSpace (𝕜 i) (Fin (n + 1))) → ℝ≥0∞}
    (h : ∫⁻ v, Φ v ∂(Measure.pi fun i => Measure.pi fun _ : Fin (n + 1) =>
      (volume : Measure (EuclideanSpace (𝕜 i) (Fin (n + 1))))) < ⊤) :
    ∫⁻ a, Φ (columnsMap 𝕜 n a) ∂μ < ⊤ := by
  let L : RealPoints 𝕜 (Fin (n + 1)) ≃L[ℝ]
      (∀ i, Fin (n + 1) → EuclideanSpace (𝕜 i) (Fin (n + 1))) :=
    (LinearEquiv.ofBijective _ bijective_columnsMap).toContinuousLinearEquiv
  have hσ (i : ι) : SigmaFinite (Measure.pi fun _ : Fin (n + 1) =>
      (volume : Measure (EuclideanSpace (𝕜 i) (Fin (n + 1))))) := Measure.pi.sigmaFinite _
  have hh (i : ι) : (Measure.pi fun _ : Fin (n + 1) =>
      (volume : Measure (EuclideanSpace (𝕜 i) (Fin (n + 1))))).IsAddHaarMeasure :=
    Measure.pi.isAddHaarMeasure _
  have hs (i : ι) : BorelSpace (Fin (n + 1) → EuclideanSpace (𝕜 i) (Fin (n + 1))) := inferInstance
  have hs' : BorelSpace (∀ i, Fin (n + 1) → EuclideanSpace (𝕜 i) (Fin (n + 1))) := Pi.borelSpace
  let ν : Measure (∀ i, Fin (n + 1) → EuclideanSpace (𝕜 i) (Fin (n + 1))) :=
    Measure.pi fun i => Measure.pi fun _ => volume
  have hν : ν.IsAddHaarMeasure := Measure.pi.isAddHaarMeasure _
  have hL : (μ.map L).IsAddHaarMeasure := L.isAddHaarMeasure_map μ
  have h₁ : ∫⁻ v, Φ v ∂(μ.map L) = ∫⁻ a, Φ (L a) ∂μ :=
    L.toHomeomorph.measurableEmbedding.lintegral_map Φ
  refine lt_of_eq_of_lt h₁.symm ?_
  rw [isAddLeftInvariant_eq_smul (μ.map L) ν]
  refine lt_of_eq_of_lt (lintegral_smul_measure _ _) ?_
  exact ENNReal.mul_lt_top ENNReal.coe_lt_top h

end MathlibExt.GeneralLinear
