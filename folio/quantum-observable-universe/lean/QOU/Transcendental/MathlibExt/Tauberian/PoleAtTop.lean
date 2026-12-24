import Mathlib.Analysis.Fourier.Inversion
import Mathlib.MeasureTheory.Integral.IntegralEqImproper

/-!
# The part of the pole for large y

The integral of a Fourier transform over a half-line tends to the integral over the line, which is a value of the function by
Fourier inversion.

Archimedean step: T3 `tendsto_pole_atTop`
-/

set_option autoImplicit false

namespace Tauberian

open MeasureTheory Complex FourierTransform Filter Topology Set

variable {h : ℝ → ℂ}

/-- The part of the pole in the limit `y → ∞`, by Fourier inversion. -/
theorem tendsto_pole_atTop (hc : Continuous h) (hi : Integrable h) (hFi : Integrable (𝓕 h)) {R : ℝ} (hR : 0 < R) :
    Tendsto (fun y => ∫ v in Ioi (0 : ℝ), 𝓕 h (R * (v - y))) atTop (𝓝 ((R⁻¹ : ℝ) * h 0)) := by
  have hFs : Integrable fun v => 𝓕 h (R * v) := hFi.comp_mul_left' hR.ne'
  have e : ∫ v, 𝓕 h (R * v) = (R⁻¹ : ℝ) * h 0 := by
    rw [Measure.integral_comp_mul_left (fun v => 𝓕 h v), abs_of_pos (inv_pos.2 hR), real_smul]
    congr 1
    have h2 := congrFun (hc.fourier_inversion hi hFi) 0
    rw [← h2, Real.fourierIntegralInv_eq]
    simp
  have h3 := (aecover_Ioi (μ := volume) tendsto_neg_atTop_atBot).integral_tendsto_of_countably_generated hFs
  rw [e] at h3
  refine h3.congr fun y => ?_
  have h4 := (measurePreserving_sub_right volume y).setIntegral_preimage_emb
    (MeasurableEquiv.subRight y).measurableEmbedding (fun v => 𝓕 h (R * v)) (Ioi (-y))
  rw [← h4]
  congr 2
  ext v; simp

end Tauberian
