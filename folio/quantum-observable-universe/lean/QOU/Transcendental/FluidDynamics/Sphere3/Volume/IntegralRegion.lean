import QOU.Transcendental.FluidDynamics.Sphere3.Volume.Defs

/-!
# The volume of a ball in the 3-sphere: `integral_region`

Part of `QOU.Transcendental.FluidDynamics.Sphere3.Volume`.

Archimedean step: T3 `integral_region`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*, §13.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open scoped Pointwise

namespace QOU.FluidDynamics.S3

local notation "⟪" x ", " y "⟫" => inner ℝ x y

/-- **The integral in polar coordinates.** -/
lemma integral_region {R : ℝ} (hR : 0 < R) (hRπ : R ≤ π) :
    ∫ x : ℝ × ℝ, (Ioi (0 : ℝ)).indicator (fun r => r ^ 2 * region R x.1 r) x.2
      = (R - sin R * cos R) / 8 := by
  rw [← integral_comp_polarCoord_symm]
  have hπ := pi_pos
  have e : ∀ x ∈ polarCoord.target, x.1 • (Ioi (0 : ℝ)).indicator
        (fun r => r ^ 2 * region R (polarCoord.symm x).1 r) (polarCoord.symm x).2
      = (Ioo (0 : ℝ) 1).indicator (fun s => s ^ 3) x.1
        * (Ioo (0 : ℝ) R).indicator (fun θ => sin θ ^ 2) x.2 := by
    rintro ⟨s, θ⟩ ⟨hs, hθ⟩
    have hs : 0 < s := hs
    have hθ : -π < θ ∧ θ < π := hθ
    change s • (Ioi (0 : ℝ)).indicator (fun r => r ^ 2 * region R (s * cos θ) r) (s * sin θ) = _
    have h1 : (s * cos θ) ^ 2 + (s * sin θ) ^ 2 = s ^ 2 := by
      linear_combination s ^ 2 * cos_sq_add_sin_sq θ
    by_cases h0 : 0 < θ
    · have hsin : 0 < sin θ := sin_pos_of_pos_of_lt_pi h0 hθ.2
      have hr : s * sin θ ∈ Ioi (0 : ℝ) := mul_pos hs hsin
      rw [Set.indicator_of_mem hr, region, h1, sqrt_sq hs.le]
      have h2 : cos R * s < s * cos θ ↔ θ < R := by
        rw [mul_comm, mul_lt_mul_iff_right₀ hs]
        exact strictAntiOn_cos.lt_iff_gt ⟨hR.le, hRπ⟩ ⟨h0.le, hθ.2.le⟩
      have h3 : s ^ 2 < 1 ↔ s < 1 := by rw [sq_lt_one_iff₀ hs.le]
      by_cases h4 : s < 1
      · by_cases h5 : θ < R
        · rw [if_pos ⟨by positivity, h3.2 h4, h2.2 h5⟩, 
            Set.indicator_of_mem (show s ∈ Ioo (0 : ℝ) 1 from ⟨hs, h4⟩),
            Set.indicator_of_mem (show θ ∈ Ioo (0 : ℝ) R from ⟨h0, h5⟩), smul_eq_mul]; ring
        · rw [if_neg fun h => h5 (h2.1 h.2.2), Set.indicator_of_notMem (s := Ioo 0 R) fun h => h5 h.2]
          simp
      · rw [if_neg fun h => h4 (h3.1 h.2.1), Set.indicator_of_notMem (s := Ioo 0 1) fun h => h4 h.2]
        simp
    · have hsin : sin θ ≤ 0 := sin_nonpos_of_nonpos_of_neg_pi_le (not_lt.1 h0) hθ.1.le
      rw [Set.indicator_of_notMem (s := Ioi 0) fun h =>
          absurd (h : 0 < s * sin θ) (not_lt.2 (mul_nonpos_of_nonneg_of_nonpos hs.le hsin)),
        Set.indicator_of_notMem (s := Ioo 0 R) fun h => h0 h.1]
      simp
  rw [setIntegral_congr_fun polarCoord.open_target.measurableSet e]
  change ∫ x in Ioi (0 : ℝ) ×ˢ Ioo (-π) π, _ = _
  rw [Measure.volume_eq_prod, setIntegral_prod_mul, setIntegral_indicator measurableSet_Ioo,
    setIntegral_indicator measurableSet_Ioo]
  have i1 : Ioi (0 : ℝ) ∩ Ioo 0 1 = Ioo 0 1 := inter_eq_self_of_subset_right fun _ h => h.1
  have i2 : Ioo (-π) π ∩ Ioo 0 R = Ioo 0 R := inter_eq_self_of_subset_right fun _ h =>
    ⟨by linarith [h.1], h.2.trans_le hRπ⟩
  rw [i1, i2, ← integral_Ioc_eq_integral_Ioo, ← integral_Ioc_eq_integral_Ioo,
    ← intervalIntegral.integral_of_le zero_le_one, ← intervalIntegral.integral_of_le hR.le,
    integral_pow, integral_sin_sq]
  simp
  ring

end QOU.FluidDynamics.S3
