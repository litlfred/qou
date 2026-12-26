import QOU.Transcendental.HyperbolicVolume.FanDisk.MeasurableSetFanTri

set_option autoImplicit false

/-!
# Fans over a disk: `polar_mem_fanTri`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.FanDisk`.

Archimedean step: T3 `polar_mem_fanTri`
-/

open Real MeasureTheory Set

namespace QOU.HyperbolicVolume

/-- In polar coordinates the triangle is `|φ| ≤ θ`, `r cos φ ≤ cos θ`. -/
theorem polar_mem_fanTri {θ r φ : ℝ} (h0 : 0 < θ) (hθ : θ < π / 2) (hr : 0 < r)
    (hφ : φ ∈ Ioo (-π) π) :
    (r * (Real.cos φ + Real.sin φ * Complex.I) : ℂ) ∈ fanTri θ ↔
      φ ∈ Icc (-θ) θ ∧ r * Real.cos φ ≤ Real.cos θ := by
  have hre : ((r * (Real.cos φ + Real.sin φ * Complex.I) : ℂ)).re = r * Real.cos φ := by
    simp [Complex.mul_re, Complex.cos_ofReal_re, Complex.sin_ofReal_re]
  have him : ((r * (Real.cos φ + Real.sin φ * Complex.I) : ℂ)).im = r * Real.sin φ := by
    simp [Complex.mul_im, Complex.cos_ofReal_re, Complex.sin_ofReal_re]
  have hcθ : 0 < Real.cos θ := Real.cos_pos_of_mem_Ioo ⟨by linarith, hθ⟩
  have htan : Real.tan θ = Real.sin θ / Real.cos θ := Real.tan_eq_sin_div_cos θ
  simp only [fanTri, mem_setOf_eq, hre, him, abs_mul, abs_of_pos hr]
  constructor
  · rintro ⟨h1, h2⟩
    refine ⟨?_, h2⟩
    have h1' : |Real.sin φ| ≤ Real.cos φ * Real.tan θ := by
      have := h1; rw [mul_assoc] at this; exact le_of_mul_le_mul_left this hr
    have hcφ : 0 < Real.cos φ := by
      by_contra hc
      push_neg at hc
      have htθ : 0 < Real.tan θ := Real.tan_pos_of_pos_of_lt_pi_div_two h0 hθ
      have hs : Real.sin φ = 0 := by
        have : Real.cos φ * Real.tan θ ≤ 0 := mul_nonpos_of_nonpos_of_nonneg hc htθ.le
        exact abs_eq_zero.mp (le_antisymm (h1'.trans this) (abs_nonneg _))
      have hsq := Real.sin_sq_add_cos_sq φ
      rw [hs] at hsq
      have hc1 : Real.cos φ = -1 := by nlinarith
      obtain ⟨n, hn⟩ := (Real.cos_eq_neg_one_iff (x := φ)).mp hc1
      have : (n : ℝ) * (2 * π) = φ - π := by linarith
      have hn0 : (n : ℝ) < 0 := by nlinarith [hφ.2, Real.pi_pos]
      have hn1 : (-1 : ℝ) < n := by nlinarith [hφ.1, Real.pi_pos]
      have : n < 0 := by exact_mod_cast hn0
      have : -1 < n := by exact_mod_cast hn1
      omega
    have hφ2 : |φ| < π / 2 := by
      by_contra hc; push_neg at hc
      have : Real.cos φ ≤ 0 := by
        rw [← Real.cos_abs]
        exact Real.cos_nonpos_of_pi_div_two_le_of_le hc (by linarith [abs_lt.mpr ⟨hφ.1, hφ.2⟩])
      linarith
    have htφ : Real.tan |φ| ≤ Real.tan θ := by
      rw [Real.tan_eq_sin_div_cos, Real.cos_abs, div_le_iff₀ hcφ]
      have : Real.sin |φ| = |Real.sin φ| := by
        rcases abs_choice φ with h | h <;> rw [h]
        · rw [abs_of_nonneg (Real.sin_nonneg_of_nonneg_of_le_pi (h ▸ abs_nonneg φ) (by linarith))]
        · rw [Real.sin_neg, abs_of_nonpos (by
            have : 0 ≤ Real.sin (-φ) := Real.sin_nonneg_of_nonneg_of_le_pi (h ▸ abs_nonneg φ)
              (by linarith)
            rw [Real.sin_neg] at this; linarith)]
      rw [this]; linarith [h1', mul_comm (Real.cos φ) (Real.tan θ)]
    have : |φ| ≤ θ := by
      by_contra hc; push_neg at hc
      have := Real.tan_lt_tan_of_lt_of_lt_pi_div_two (by linarith : -(π / 2) < θ) hφ2 hc
      linarith
    exact ⟨by linarith [neg_abs_le φ], by linarith [le_abs_self φ]⟩
  · rintro ⟨⟨h1, h2⟩, h3⟩
    refine ⟨?_, h3⟩
    have hcφ : 0 < Real.cos φ := Real.cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩
    have habs : |φ| ≤ θ := abs_le.mpr ⟨h1, h2⟩
    have htφ : Real.tan |φ| ≤ Real.tan θ := by
      rcases habs.lt_or_eq with h | h
      · exact (Real.tan_lt_tan_of_lt_of_lt_pi_div_two (by linarith [abs_nonneg φ]) hθ h).le
      · rw [h]
    have hs : |Real.sin φ| = Real.sin |φ| := by
      rcases abs_choice φ with h | h <;> rw [h]
      · exact abs_of_nonneg (Real.sin_nonneg_of_nonneg_of_le_pi (h ▸ abs_nonneg φ) (by linarith))
      · rw [Real.sin_neg]
        have : 0 ≤ Real.sin (-φ) := Real.sin_nonneg_of_nonneg_of_le_pi (h ▸ abs_nonneg φ)
          (by linarith)
        rw [Real.sin_neg] at this
        exact abs_of_nonpos (by linarith)
    rw [Real.tan_eq_sin_div_cos, Real.cos_abs, div_le_iff₀ hcφ] at htφ
    rw [mul_assoc]
    apply mul_le_mul_of_nonneg_left _ hr.le
    rw [hs]; linarith [mul_comm (Real.cos φ) (Real.tan θ)]

end QOU.HyperbolicVolume
