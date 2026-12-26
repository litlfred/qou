import QOU.Transcendental.HyperbolicVolume.FanDisk.MeasurableShadowDensity

set_option autoImplicit false

/-!
# Fans over a disk: `fan_inner`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.FanDisk`.

Archimedean step: T3 `fan_inner`
-/

open Real MeasureTheory Set

namespace QOU.HyperbolicVolume

/-- The radial profile of the fan triangle at angle `φ`, for `|φ| < θ`. -/
theorem fan_inner {θ φ : ℝ} (h0 : 0 < θ) (hθ : θ < π / 2) (hφ : φ ∈ Ioo (-π) π) :
    ∫⁻ r in Ioi (0:ℝ), ENNReal.ofReal r *
        (fanTri θ).indicator shadowDensity (Complex.polarCoord.symm (r, φ))
      = (Icc (-θ) θ).indicator (fun φ => ∫⁻ r in Ioc (0:ℝ) (Real.cos θ / Real.cos φ),
          ENNReal.ofReal (r * (1 / (2 * (1 - r ^ 2))))) φ := by
  by_cases hI : φ ∈ Icc (-θ) θ
  · rw [indicator_of_mem hI]
    have hcφ : 0 < Real.cos φ := Real.cos_pos_of_mem_Ioo ⟨by linarith [hI.1], by linarith [hI.2]⟩
    rw [← Ioi_inter_Iic, inter_comm, ← Measure.restrict_restrict measurableSet_Iic,
      ← lintegral_indicator measurableSet_Iic]
    refine setLIntegral_congr_fun measurableSet_Ioi (fun r hr => ?_)
    have hr : (0:ℝ) < r := hr
    simp only [Complex.polarCoord_symm_apply]
    by_cases hle : r ≤ Real.cos θ / Real.cos φ
    · have hmem : (r * (Real.cos φ + Real.sin φ * Complex.I) : ℂ) ∈ fanTri θ :=
        (polar_mem_fanTri h0 hθ hr hφ).mpr ⟨hI, (le_div_iff₀ hcφ).mp hle⟩
      rw [indicator_of_mem hmem, indicator_of_mem (show r ∈ Iic _ from hle), shadowDensity,
        ← ENNReal.ofReal_mul hr.le]
      congr 2
      have : ‖(r * (Real.cos φ + Real.sin φ * Complex.I) : ℂ)‖ = r := by
        have := Complex.norm_polarCoord_symm (r, φ)
        simp only [Complex.polarCoord_symm_apply] at this
        rw [this, abs_of_pos hr]
      rw [this]
    · have hmem : (r * (Real.cos φ + Real.sin φ * Complex.I) : ℂ) ∉ fanTri θ := by
        rw [polar_mem_fanTri h0 hθ hr hφ]
        rintro ⟨_, h⟩; exact hle ((le_div_iff₀ hcφ).mpr h)
      rw [indicator_of_notMem hmem, indicator_of_notMem (show r ∉ Iic _ from hle), mul_zero]
  · rw [indicator_of_notMem hI]
    refine (setLIntegral_congr_fun measurableSet_Ioi (fun r hr => ?_)).trans (lintegral_zero)
    have hr : (0:ℝ) < r := hr
    have hmem : Complex.polarCoord.symm (r, φ) ∉ fanTri θ := by
      rw [Complex.polarCoord_symm_apply, polar_mem_fanTri h0 hθ hr hφ]
      exact fun h => hI h.1
    rw [indicator_of_notMem hmem, mul_zero]

end QOU.HyperbolicVolume
