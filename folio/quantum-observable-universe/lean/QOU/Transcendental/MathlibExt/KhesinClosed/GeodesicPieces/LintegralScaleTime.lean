import QOU.Transcendental.MathlibExt.KhesinClosed.GeodesicPieces.GeoEqSmul

/-!
# Short pieces of shortest geodesics: `lintegral_scale_time`

One step towards `exists_stay`; see `GeodesicPieces.lean`.

Archimedean step: T2 lintegral_scale_time
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ENNReal
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

/-- An affine change of time in an integral. -/
lemma lintegral_scale_time {L : ℝ} (hL : 0 < L) (a b : ℝ) (F : ℝ → ℝ≥0∞) :
    ∫⁻ s in Icc a b, ENNReal.ofReal L * F (L * (s - a)) = ∫⁻ σ in Icc 0 (L * (b - a)), F σ := by
  let φ : ℝ ≃ᵐ ℝ := (MeasurableEquiv.mulLeft₀ L hL.ne').trans (MeasurableEquiv.addRight (-(L * a)))
  have hφ : ∀ t, φ t = L * (t - a) := fun t => by
    change L * t + -(L * a) = _; ring
  have h2 : (volume : Measure ℝ).map φ = ENNReal.ofReal |L⁻¹| • volume := by
    have h3 : (φ : ℝ → ℝ) = (fun t => t + -(L * a)) ∘ fun t => L * t := rfl
    rw [h3, ← Measure.map_map (by fun_prop) (by fun_prop), Real.map_volume_mul_left hL.ne',
      Measure.map_smul _ (by fun_prop), (measurePreserving_add_right volume (-(L * a))).map_eq]
  have h4 : (volume : Measure ℝ) = ENNReal.ofReal L • (volume : Measure ℝ).map φ := by
    rw [h2, smul_smul, ← ENNReal.ofReal_mul hL.le, abs_of_pos (inv_pos.2 hL),
      mul_inv_cancel₀ hL.ne', ENNReal.ofReal_one, one_smul]
  conv_rhs => rw [h4]
  rw [Measure.restrict_smul, lintegral_smul_measure, φ.measurableEmbedding.restrict_map,
    lintegral_map_equiv, smul_eq_mul, ← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
  have h5 : φ ⁻¹' Icc 0 (L * (b - a)) = Icc a b := by
    ext t
    rw [mem_preimage, hφ, mem_Icc, mem_Icc, mul_le_mul_iff_right₀ hL, sub_le_sub_iff_right,
      mul_nonneg_iff_of_pos_left hL, sub_nonneg]
  rw [h5]
  exact lintegral_congr fun t => by rw [hφ]

end

end MathlibExt.KhesinClosed
