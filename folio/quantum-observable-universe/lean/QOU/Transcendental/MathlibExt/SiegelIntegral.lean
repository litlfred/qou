import QOU.Transcendental.MathlibExt.SiegelIntegral.LintegralWeightLtTop

/-!
# The integral of the weight over a Siegel set

The integral of the power `m` of the weight over the part with bounded determinant of a Siegel set
in the product of the groups `GL_N(𝕜ᵢ)` is finite if `m < (N - 1) ∑ᵢ [𝕜ᵢ : ℝ]`.  For the places of a
number field `K` the condition is `m < (N - 1) [K : ℚ]`.

* `GeneralLinear.lintegral_frames_lt_top`: the integral over the frames.
* `GeneralLinear.lintegral_weight_lt_top`: the integral over the group.

Archimedean step: T1 `GeneralLinear.siegelIntegrable`
-/

namespace MathlibExt.GeneralLinear

open Set MeasureTheory Measure HermitianSquares UnitModulus SquareIntegrableForms GramCoordinates
  FrameIntegral TorusIntegral Module EquivariantDecomposition
open scoped ENNReal

variable {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)] {n : ℕ}

/-- **The integral property of `GL_{n+1}` over a number field `K`** for the exponents
`m < n [K : ℚ]`. -/
theorem siegelIntegrable (K : Type) [Field K] [NumberField K]
    [MeasurableSpace (PlacePoints K (Fin (n + 1)))] [BorelSpace (PlacePoints K (Fin (n + 1)))]
    (μ : Measure (PlacePoints K (Fin (n + 1)))) [μ.IsAddHaarMeasure] {m : ℕ}
    (hm : m < n * finrank ℚ K) : SiegelIntegrable K (n + 1) (HaarUnits.haar μ) m := by
  have h : ∑ w : Places K, finrank ℝ (PlaceField w) = finrank ℚ K := by
    have h := prod_norm_placeEmbedding (K := K) 2
    simp only [map_ofNat, RCLike.norm_ofNat] at h
    rw [← map_ofNat (algebraMap ℚ K) 2, Algebra.norm_algebraMap, Finset.prod_pow_eq_pow_sum,
      Rat.cast_pow, Rat.cast_ofNat, abs_of_pos (by positivity)] at h
    exact pow_right_injective₀ two_pos (by norm_num) h
  exact lintegral_weight_lt_top (𝕜 := fun w : Places K => PlaceField w) μ
    (hm.trans_eq (congrArg _ h.symm))

end MathlibExt.GeneralLinear
